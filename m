From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils override withAllTargets does not work
Date: Sun, 10 Apr 2022 07:51:06 +0000
Message-ID: <82792.c1094209723@nixpkgs.nixlore.dev>
In-Reply-To: <82792@nixpkgs.nixlore.dev>
References: <82792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82792#issuecomment-1094209723
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a problem. I think the trigger is the use of `fetchpatch` in `libbfd`, but I don't understand why it matter for override.

CLI reproducer:

```
$ nix build  --impure --expr 'with import ./. {}; binutils-unwrapped.override { withAllTargets = true; }'
error: anonymous function at /home/slyfox/dev/git/nixpkgs-master/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'postFetch'

       at /home/slyfox/dev/git/nixpkgs-master/pkgs/build-support/fetchpatch/default.nix:31:1:

           30| in
           31| lib.throwIfNot (excludes == [] || includes == [])
             | ^
           32|   "fetchpatch: cannot use excludes and includes simultaneously"
(use '--show-trace' to show detailed location information)
```
