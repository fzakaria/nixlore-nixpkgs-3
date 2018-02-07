From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox doesn't see host pulseaudio, audio doesn't work
Date: Wed, 07 Feb 2018 22:37:07 +0000
Message-ID: <34712.c363935050@nixpkgs.nixlore.dev>
In-Reply-To: <34712@nixpkgs.nixlore.dev>
References: <34712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34712#issuecomment-363935050
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did this previously work for you?

I ask because some googling of my own turns up results like:
* https://www.reddit.com/r/archlinux/comments/7tdtis/firefox_flash_no_audio/
* https://bbs.archlinux.org/viewtopic.php?id=233904
and particularly:
* https://bugzilla.mozilla.org/show_bug.cgi?id=1430274
which suggests this is a recent bug in that alsa no longer works.

(I know it's about pulseaudio but if the fallback stopped working perhaps that's related)

---------

Anyway looking at the store path you posted (YAY nix!), it looks like the LD_LIBRARY_PATH set there (it's a wrapper script) does not contain libpulseaudio, suggesting the wrapper wasn't generated with pulseaudio support.

(which apparently is controlled by `config.pulseaudio`:)
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/wrapper.nix#L74

So perhaps this problem can be reduced to "how do I set config options on non-NixOS?".
If so, the answer somewhat depends on how you're doing things but probably setting "pulseaudio = true;" in your `~/.config/nixpkgs/config.nix` would do the trick.  If you don't have this file already, try something like:

```
$ mkdir -p ~/.config/nixpkgs
$ echo "{ pulseaudio = true; }" > ~/.config/nixpkgs/config.nix
```

and see if that fixes things (after re-installing/updating firefox)?
