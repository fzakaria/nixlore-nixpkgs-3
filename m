From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs does not evaluate
Date: Sat, 25 Nov 2017 07:06:28 +0000
Message-ID: <31884.c346923471@nixpkgs.nixlore.dev>
In-Reply-To: <31884@nixpkgs.nixlore.dev>
References: <31884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31884#issuecomment-346923471
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of query:
```
NIXPKGS_ALLOW_INSECURE=1
nix eval "(let pkgs = import <nixpkgs> { 
    config.allowBroken = true; config.allowUnfree = true;
 }; 
lib = import <nixpkgs/lib>; 
in lib.mapAttrs (k: v: v.name or \"\") pkgs)"
```
`tryEval` won't help much in this case.
