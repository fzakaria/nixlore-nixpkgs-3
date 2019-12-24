From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT 6.18.04 requires clang++?
Date: Tue, 24 Dec 2019 17:43:53 +0000
Message-ID: <76365.c568783930@nixpkgs.nixlore.dev>
In-Reply-To: <76365@nixpkgs.nixlore.dev>
References: <76365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76365#issuecomment-568783930
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yipengsun 
I believe you should be able to get nix-env with both clang and gcc. It even tells you how to do it (set the "priorities" for the overlapping files like c++).

I tried to reproduce your problem and found that I'm unable to use root installed via nix-env:
```
# nix-env -f channel:nixpkgs-19.09-darwin -iA root
installing 'root-6.12.06'
building '/nix/store/ws0q15nxi04xc7g4s9l0b90ljp8ldyvs-user-environment.drv'...
created 4036 symlinks in user environment
# root -b
```
```
# nix-env -f channel:nixpkgs-unstable -iA root
installing 'root-6.18.04'
building '/nix/store/fjz7285j9lb9hh15an3nxvg44vmdymk6-user-environment.drv'...
created 4016 symlinks in user environment
# root -b
```
What I see here is that "root -b" just doesn't start without any error. If I run it without "-b", then it shows the splash screen which doesn't disappear until I click on it, it then also finishes without an error.

Installing clang doesn't fix this for me (and I also don't have XCode or Command Line Tools installed). I tried inspecting the root process with dtrace (running "sudo dtruss -n root" in a separate terminal) and it doesn't mention anything about using clang. @yipengsun, Could it be that you have some rootlogon.C or some other rc file that, maybe, triggers ACLiC?

At the same time it works just fine when I use it from the nix-shell (which does provide clang among other things):
```
# nix-shell -I nixpkgs=channel:nixpkgs-19.09-darwin -p root  --pure --run "root"
sh: xcode-select: command not found
   ------------------------------------------------------------
  | Welcome to ROOT 6.12/06                http://root.cern.ch |
  |                               (c) 1995-2017, The ROOT Team |
  | Built for macosx64                                         |
  | From tag v6-12-06, 9 February 2018                         |
  | Try '.help', '.demo', '.license', '.credits', '.quit'/'.q' |
   ------------------------------------------------------------

root [0] .q
```
```
# nix-shell -I nixpkgs=channel:nixpkgs-unstable -p root  --pure --run "root"    
   ------------------------------------------------------------
  | Welcome to ROOT 6.18/04                  https://root.cern |
  |                               (c) 1995-2019, The ROOT Team |
  | Built for macosx64 on Sep 11 2019, 15:38:23                |
  | From tags/v6-18-04@v6-18-04                                |
  | Try '.help', '.demo', '.license', '.credits', '.quit'/'.q' |
   ------------------------------------------------------------

root [0] .q
```
