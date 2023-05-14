From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add speechd module
Date: Sun, 14 May 2023 00:12:41 +0000
Message-ID: <39500.c1546773895@nixpkgs.nixlore.dev>
In-Reply-To: <39500@nixpkgs.nixlore.dev>
References: <39500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39500#issuecomment-1546773895
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably lay out a clear image of what we want this to do first. Right now the package seems to be doing [what I would ordinarily expect a module to be handling.](https://github.com/NixOS/nixpkgs/blob/9656e85a15a0fe67847ee8cdb99a20d8df499962/pkgs/development/libraries/speechd/default.nix#L16-L23) We **could** simply have a module which that starts the systemd service provided by the package, but I like to think we could do a little better than that. For example, we could be checking the config for certain values (pulse, alsa, pipewire pulse/alsa options come to mind) and determine *within the module* which flags should be passed (or settings set), instead of handing that burden to the user. If I set `pipewire.pulse.enable = true` it should be fairly obvious that I would want speechd to use pulse. And if for some reason I didn't, we could have `speechd.audioMethod` to override, not unlike how pinentry is handled in the gnupg module. 
`speechd.settings` is an obvious addition. The [syntax](https://htmlpreview.github.io/?https://github.com/brailcom/speechd/blob/master/doc/speech-dispatcher.html#Configuration-file-syntax) could be troublesome. If a dotconf format works out, dedicated modules for speech engines open up some possibilities: speechd supports [generic modules](https://htmlpreview.github.io/?https://github.com/brailcom/speechd/blob/master/doc/speech-dispatcher.html#Configuration-of-the-Generic-Output-Module), which we can use to extend support to some other engines such as coqui TTS and place these behind `speechd.*`. Beyond that, we could have `speechd.modules` where you could define custom modules.
