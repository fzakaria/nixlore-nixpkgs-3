From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sat, 04 Apr 2020 16:52:27 +0000
Message-ID: <76420.c609057223@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-609057223
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@babariviere ok, I think I found a few interesting things. First: on Android Studio v3.5.3, if I go into the Terminal and run flutter doctor, I immediately get a segfault. strace shows that this happens after opening `/usr/lib/libc.so`, so there might be some libc incompatibilities?

However, I could make Android Studio v3.6.2 successfully open the terminal by changing the Terminal settings in `Settings -> Tools -> Terminal -> Shell Path` from the previous value of `/nix/store/rn5dmlak31vg3fjv94y8gwy1pn6vbdab-bash-interactive-4.4-p23/bin/bash` to `/usr/bin/bash`.

Would you mind having a look what your `Shell Path` setting is? I don't really know what is 'right' to put there. However, when I run the shell with `/usr/bin/bash`, I then get a segfault when I run any command that is part of my system, but is not part of the nix-shell that I built (e.g. `zsh`, or even `/run/current-system/sw/bin/strace`). Other things like `adb` and `flutter` work fine though.

To me this looks to be some kind of incompatibilities between the binaries I have in the FHS env and the binaries I have on my system. Is this the expected behavior, because of the FHS env? I never experienced something like this before honestly.
