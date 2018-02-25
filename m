From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nix.package = pkgs.nixUnstable) running basic nix-shell or nix-repl commands causes user to be logged out
Date: Sun, 25 Feb 2018 03:32:31 +0000
Message-ID: <35485.c368280202@nixpkgs.nixlore.dev>
In-Reply-To: <35485@nixpkgs.nixlore.dev>
References: <35485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35485#issuecomment-368280202
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nix-info --run "nix-info -m"` no longer causes the logout behavior...

This doesn't either:
```
$ nix repl
nix-repl> :l <nixpkgs>
Added 8486 variables.

nix-repl> d = derivation { name = "myname"; builder = "${coreutils}/bin/true"; system = builtins.currentSystem; }

nix-repl> :b d
these derivations will be built:
  /nix/store/8qffj0frsd2ns9dcjskk0ga7d78b5rxr-myname.drv
building '/nix/store/8qffj0frsd2ns9dcjskk0ga7d78b5rxr-myname.drv'...
builder for '/nix/store/8qffj0frsd2ns9dcjskk0ga7d78b5rxr-myname.drv' failed to produce output path '/nix/store/b783ggvxbq41ksn2hj548fx5j7np73iq-myname'
error: build of '/nix/store/8qffj0frsd2ns9dcjskk0ga7d78b5rxr-myname.drv' failed
```
I have _no idea_ what was wrong
