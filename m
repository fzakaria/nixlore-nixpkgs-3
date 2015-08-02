From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #7272 - Allow users to override importsArgs in eval-config.nix.
Date: Sun, 02 Aug 2015 16:04:06 +0000
Message-ID: <8932.c127039823@nixpkgs.nixlore.dev>
In-Reply-To: <8932@nixpkgs.nixlore.dev>
References: <8932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8932#issuecomment-127039823
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman,

Basically, this would work the same way as you described in https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-92769745 , except that instead of having an argument named `extraArgs` it would be named `importsArgs`, in your release.nix file:
```
 1 {
 2   wizynet
 3 , hydra_path
 4 , rg_path
 5 , wizytests_path
 6 , kodiOffPath
 7 , nixpkgs
 8 }:
 9 
10 let
11 
12   pkgs = import nixpkgs { };
13 
14   eval = modules: (import <nixpkgs/nixos/lib/eval-config.nix> {
15     inherit modules;
16     importsArgs = {
17       inherit hydra_path rg_path wizytests_path kodiOffPath;
18     };
19   });
```
Also, I recall @edolstra mentioning that hydra updates NIX_PATH environment variable with the path of the project inputs, such that you should be able to use <hydra_path> in your import statements.  If this alternative works for you, this would avoid landing the current fix.
