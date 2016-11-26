From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 15:22:16 +0000
Message-ID: <15043.rc89673113@nixpkgs.nixlore.dev>
In-Reply-To: <15043.patch.5c6234a7d3f0@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.patch.5c6234a7d3f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89673113
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -72,75 +57,9 @@ let
>    # deterministically inferred the same way.
>    nixpkgsFun = newArgs: import ./. (args // newArgs);

`args` contains the `config` and `platform` attributes given as argument to the function contained in this file.  Prior to this modification, these arguments were overwritten by the `config` and `platform` defined in the same let block as the stages.  After moving the stages to the `stage.nix` file, these `config` and `platform` attributes are no longer overwritten.

You should probably redefine `args` as follow:

```nix
let
  args = args_ // { inherit config platform; };
```
