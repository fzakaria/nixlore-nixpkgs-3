From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixing incompatible Qt library (version 0x50902) with this library (version 0x50901)
Date: Sun, 12 Nov 2017 01:54:17 +0000
Message-ID: <30551.c343707838@nixpkgs.nixlore.dev>
In-Reply-To: <30551@nixpkgs.nixlore.dev>
References: <30551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-343707838
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ebzzry Looking at your `strace`, it should help if you remove `/run/current-system/sw/bin` from your `PATH` before running an application installed in the user environment when your system Qt and user Qt are out of sync: `PATH=$(sed 's#/run/current-system/sw/bin:##' <<<"$PATH") VirtualBox`. Vice versa, to run a Qt application installed in the system environment, remove your user environment from the PATH.

You won't have to do this if you could make these two commands output the same (or make the second one output `No such file or directory`):
```
realpath /run/current-system/sw/lib/qt-5.9/plugins/platforms/libqminimal.so
realpath /nix/var/nix/profiles/per-user/ebzzry/profile/lib/qt-5.9/plugins/platforms/libqminimal.so
```
