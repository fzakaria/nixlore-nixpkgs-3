From: "Adjective-Object" <Adjective-Object@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-format: init at 0.3.1
Date: Sun, 29 May 2016 23:38:47 +0000
Message-ID: <15817.c222389543@nixpkgs.nixlore.dev>
In-Reply-To: <15817@nixpkgs.nixlore.dev>
References: <15817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15817#issuecomment-222389543
X-GitHub-Login: Adjective-Object
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, unfamiliar with cabal2nix's options. 

The line fails with a sha mismatch when I try to install the .nix file from the suggested cabal2nix call.

```
 add/elm-format ✚❯ nix-env -f ~/Projects/nixpkgs/default.nix -iA elmPackages.elm-format
replacing old ‘elm-format-0.3.1’
installing ‘elm-format-0.3.1’
these derivations will be built:
  /nix/store/x77bqm4v5vnbc4l7yv0r817861w9n03f-elm-format-0637f37.drv
  /nix/store/m5d2rv2xf730zzklc6xy1aq9545nfs2n-elm-format-0.3.1.drv
building path(s) ‘/nix/store/0d2m573innkai8rf0g3vb8hdjrjpyamq-elm-format-0637f37’
exporting http://github.com/avh4/elm-format (rev 0637f3772de2297d12ea35f5b66961e1d827552c) into /nix/store/0d2m573innkai8rf0g3vb8hdjrjpyamq-elm-format-0637f37
Initialized empty Git repository in /nix/store/0d2m573innkai8rf0g3vb8hdjrjpyamq-elm-format-0637f37/.git/
fatal: Invalid refspec '+refs/tags/0.3.1-alpha^{}'
remote: Counting objects: 6263, done.        
remote: Total 6263 (delta 0), reused 0 (delta 0), pack-reused 6263        
Receiving objects: 100% (6263/6263), 1.08 MiB | 759.00 KiB/s, done.
Resolving deltas: 100% (3970/3970), done.
From http://github.com/avh4/elm-format
 * [new branch]      haskell-tests -> origin/haskell-tests
 * [new branch]      master     -> origin/master
 * [new branch]      trailing-commas -> origin/trailing-commas
 * [new branch]      version    -> origin/version
 * [new tag]         0.1-alpha-1 -> 0.1-alpha-1
 * [new tag]         0.1-alpha2 -> 0.1-alpha2
 * [new tag]         0.2.0-alpha -> 0.2.0-alpha
 * [new tag]         0.3.0-alpha -> 0.3.0-alpha
 * [new tag]         0.3.0-alpha-elm017rc1-rc1 -> 0.3.0-alpha-elm017rc1-rc1
 * [new tag]         0.3.1-alpha -> 0.3.1-alpha
Switched to a new branch 'fetchgit'
removing `.git'...
output path ‘/nix/store/0d2m573innkai8rf0g3vb8hdjrjpyamq-elm-format-0637f37’ has r:sha256 hash ‘04kl50kzvjf4i140dlhs6f9fd2wmk6cnvyfamx2xh8vbwbnwrkj4’ when ‘0rp2zhyqg864i47nswl9lr00fm6vzsmzmbcrwp56ma2rshpvfl79’ was expected
cannot build derivation ‘/nix/store/m5d2rv2xf730zzklc6xy1aq9545nfs2n-elm-format-0.3.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/m5d2rv2xf730zzklc6xy1aq9545nfs2n-elm-format-0.3.1.drv’ failed
```

It's possible that something in my environment is nonstandard for nix since it's installed on top of xubuntu and somehow throws a wrench into the hashing process? That seems unlikely though.
