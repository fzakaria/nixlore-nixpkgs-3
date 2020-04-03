From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvtm doesn't build for aarch64
Date: Fri, 03 Apr 2020 07:21:10 +0000
Message-ID: <83575.c608273583@nixpkgs.nixlore.dev>
In-Reply-To: <83575@nixpkgs.nixlore.dev>
References: <83575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83575#issuecomment-608273583
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  /bin/sh: tic: not found
```
Weird... ncurses is part of the build inputs and it's the one that provides `tic`.. Could you show the output of these command on that aarch machine:
```
ls -l $(nix-build '<nixpkgs>' -A ncurses.dev)/bin/
ls -l $(nix-build '<nixpkgs>' -A ncurses)/bin/
find $(nix-build '<nixos>' -A ncurses) $(nix-build '<nixos>' -A ncurses.dev) -name 'tic'
```
