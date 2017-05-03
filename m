From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git-flow missing runtime dependencies git and getopt
Date: Wed, 03 May 2017 19:49:31 +0000
Message-ID: <25487.c299016150@nixpkgs.nixlore.dev>
In-Reply-To: <25487@nixpkgs.nixlore.dev>
References: <25487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25487#issuecomment-299016150
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it turned out that with pure nix shell, it doesn't work. So here's a more comprehensive bug(?) report. I'm not sure if this is a bug or is this just how it's supposed to be. To me, this seems weird.

## Issue description

`gitAndTools.gitflow` doesn't work without manually adding build time dependencies `git` and `getopt` to the environment.

### Steps to reproduce

Let's create some playground:
```
$ mkdir /tmp/foobar
$ cd /tmp/foobar
```
Gitflow doesn't install git so it cannot be used:
```
$ nix-shell --pure -p gitAndTools.gitflow
$ git init
bash: git: command not found
$ exit
```
Also, getopt is missing:
```
$ nix-shell --pure -p gitAndTools.gitflow -p git
$ git init
$ git commit --allow-empty -m "initial commit"
$ git flow init
/nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 158: _flags_fatal: command not found
/nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 273: [: too many arguments
/nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 273: [: too many arguments
/nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 273: [: too many arguments
/nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 273: [: too many arguments
/nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 273: [: too many arguments
/nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 273: [: too many arguments
/nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 273: [: too many arguments
/nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 273: [: too many arguments
/nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 1022: [: -ne: unary operator expected
flags:WARN /nix/store/m6yvaai1hdijfy52f544nw2fxc5sq27a-gitflow-1.10.2/bin/gitflow-shFlags: line 739: getopt: command not found
flags:FATAL unable to parse provided options with getopt.
$ exit
```
With both git and getopt given, it gitflow works:
```
$ nix-shell --pure -p gitAndTools.gitflow -p git -p getopt
$ git flow init
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ nixos-version
17.09.git.88fe719 (Hummingbird)
```
* Nix version: (run `nix-env --version`)
```
$ nix-env --version
nix-env (Nix) 1.11.9
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09.git.88fe719e64M"
```
