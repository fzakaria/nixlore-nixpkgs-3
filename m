From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Watchman on OS X doesn't build with FSEvents
Date: Thu, 12 Oct 2017 17:18:55 +0000
Message-ID: <14309.c336206021@nixpkgs.nixlore.dev>
In-Reply-To: <14309@nixpkgs.nixlore.dev>
References: <14309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14309#issuecomment-336206021
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recreated using this derivation breaks on 10.12.6 (16G29):
## environment setup steps
```
$ nix-channel --list      
nixpkgs https://nixos.org/channels/nixpkgs-unstable
$ nix-env -i watchman
```
## actual reproduction
```
$ cd /tmp && mkdir foo
$ watchman watch-project foo 
$ touch foo/test
```
After the touch command, you should see something like the following in your terminal:
```
_path_files:467: too many open files in system: /dev/null
_path_files:467: too many open files in system: /dev/null
```
You have to run `pkill watchman` to free up the system.
