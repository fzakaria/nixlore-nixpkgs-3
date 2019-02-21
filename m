From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snd_pcm_oss module not found
Date: Thu, 21 Feb 2019 12:37:40 +0000
Message-ID: <54074.c465984684@nixpkgs.nixlore.dev>
In-Reply-To: <54074@nixpkgs.nixlore.dev>
References: <54074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54074#issuecomment-465984684
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we sure this is a complete fix?

I don't know much about sound daemons on Linux, but I did run across [this statement in the Arch wiki](https://wiki.archlinux.org/index.php/PulseAudio) (emphasis added):

> To prevent applications from using ALSA's OSS emulation and bypassing PulseAudio (thereby preventing other applications from playing sound), __make sure the module `snd_pcm_oss` is not being loaded__

Perhaps we also need to check `hardware.pulseaudio.enable` before inserting `snd_pcm_oss` into `boot.kernelModules` at https://github.com/NixOS/nixpkgs/blob/release-18.09/nixos/modules/services/audio/alsa.nix#L100?

I don't know if this is necessary, or really how to test it, but if the Arch wiki is correct, it seems like inserting this module risks breaking pulseaudio.
