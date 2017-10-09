From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Mon, 09 Oct 2017 01:28:05 +0000
Message-ID: <27050.c335052950@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-335052950
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-env -q what, exactly?

Literally that command, `nix-env -q`. The packages installed in your user and system profile can interfere with plugin loading if they are outdated; that command lists them.

> that is, in a kcms subdirectory rather than in lib/qt-5.9/plugins.

That is where they are supposed to be. `kcmutils` searches the `kcms` subdirectory of the entries in the plugin path. The error message does not reflect the actual search path for KCMs. I patched `kcmutils` to output extra debugging information from the plugin loader; unfortunately now it prints some irrelevant stuff, too. (The original message doesn't even tell you _which_ plugin failed to load, it's totally useless for bug reports). The only accurate part of the message is
```
Error loading plugin "kcm_pulseaudio" "The shared library was not found."
```
Even this isn't _entirely_ true. We have to take it with a grain of salt: maybe it really didn't find the library, but maybe it found *a* library that it couldn't load. That's why I wanted to know what is in your user and system profile; to know if there is anything that could be interfering with loading.

If there are no outdated packages in your profiles, could you try to run `systemsettings5` under `strace`? That will confirm if the library truly cannot be found, or just cannot be loaded.

I should add: I do get the same message that you see, but then System Settings _loads the KCM anyway_ despite claiming it "can't be found"; the message itself seems to be spurious.
