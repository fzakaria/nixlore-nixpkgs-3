From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update beamPackages.hex to 0.14.0
Date: Sun, 30 Oct 2016 14:15:05 +0000
Message-ID: <19994.rc85660637@nixpkgs.nixlore.dev>
In-Reply-To: <19994.patch.49d3386c30eb@nixpkgs.nixlore.dev>
References: <19994@nixpkgs.nixlore.dev> <19994.patch.49d3386c30eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19994#discussion_r85660637
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
> @@ -8,13 +8,13 @@ let
> [...]
> +    version = "v0.14.0";
>  
>      src = fetchFromGitHub {
>          owner = "hexpm";
>          repo = "hex";
> -        rev = "f5e200ad95f030f0a7ab88a86545dd0dde1ee521";
> -        sha256 = "0n4cgmnbmglarydls9pmxznbzp49pv85ncbd4f2lp1fm7qr08xfw";
> +        rev = "cd6111d29b67bb9db8e6844bef568e65ca4c32a1";

I think you can just use `${version}` here which fetches the tag `v0.14.0` which is exactly what you want. Then updating is less of a hassle.
