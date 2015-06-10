From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta priority is ignored
Date: Wed, 10 Jun 2015 22:15:27 +0000
Message-ID: <7425.c110934039@nixpkgs.nixlore.dev>
In-Reply-To: <7425@nixpkgs.nixlore.dev>
References: <7425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7425#issuecomment-110934039
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even something as simple as `my-git = pkgs.stdenv.lib.overrideDerivation pkgs.git (attrs: attrs);` gives
```
[shana@lenalee:~/programming/yi-rope]$ NIX_PATH="nixpkgs=$HOME/programming/nixpkgs" nix-env -f '<nixpkgs>' --dry-run -iA my-git --show-trace
(dry run; not doing anything)
installing ‘git-minimal-2.4.1’
error: while evaluating the attribute ‘meta’ of the derivation ‘git-minimal-2.4.1’ at /home/shana/programming/nixpkgs/lib/meta.nix:31:38:
cannot coerce a set to a string, at /home/shana/programming/nixpkgs/lib/meta.nix:31:38
```
Where the relevant line (with current HEAD) is
```
  updateName = updater: drv: drv // {name = updater (drv.name);};
```
this meta business seems very fishy
