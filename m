From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT 6.18.04 requires clang++?
Date: Wed, 25 Dec 2019 02:31:16 +0000
Message-ID: <76365.c568824337@nixpkgs.nixlore.dev>
In-Reply-To: <76365@nixpkgs.nixlore.dev>
References: <76365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76365#issuecomment-568824337
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I figured out why I had the problem. First I noticed that I am able to run root by dereferencing the symlink first. By that I mean that this breaks:
```
# ~/.nix-profile/bin/root
```
and this works:
```
# $(readlink ~/.nix-profile/bin/root)
```
So something must be wrong with my current profile. I had quite a few packages installed, but, by trying the most suspicious ones, I managed to find the conflict with `darwin.binutils`. Steps to reproduce (warning: -r removes packages from your profile, make sure you have an idea how to rollback if you want to play around with this):
```
# nix-env -f channel:nixpkgs-unstable -r -iA nix -iA cacert -iA root
# root
   ------------------------------------------------------------
  | Welcome to ROOT 6.18/04                  https://root.cern |
  |                               (c) 1995-2019, The ROOT Team |
  | Built for macosx64 on Sep 11 2019, 15:38:23                |
  | From tags/v6-18-04@v6-18-04                                |
  | Try '.help', '.demo', '.license', '.credits', '.quit'/'.q' |
   ------------------------------------------------------------

root [0] .q
```
And this breaks:
```
# nix-env -f channel:nixpkgs-unstable -r -iA nix -iA cacert -iA root -iA darwin.binutils
# root
```
I'm not sure what is going on. I think this looks like the issue with the routine that ROOT is performing at startup.

I also have the stub executables on 10.14, they were around for a long time. It could be that there is some kind of silent mode to disable the popup, because I can manually bring the window using "xcode-select --install", but "clang++" just prints a message into the terminal.
