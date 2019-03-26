From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc missing: How to use releaseTools.debBuild?
Date: Tue, 26 Mar 2019 20:06:08 +0000
Message-ID: <58379.c476826482@nixpkgs.nixlore.dev>
In-Reply-To: <58379@nixpkgs.nixlore.dev>
References: <58379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58379#issuecomment-476826482
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're missing a `{}` :)
```nix
let
  pkgs = import ./default.nix {}; # Compare with `import <nixpkgs> {}`
  vm   = pkgs.vmTools.diskImageFuns.debian8x86_64 {};
  args = {
    diskImage = vm;
     src  = pkgs.vim;
   };
in
pkgs.releaseTools.debBuild args
```
