From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempita: fix broken repo
Date: Sun, 09 Feb 2020 05:26:45 +0000
Message-ID: <79209.rc376756277@nixpkgs.nixlore.dev>
In-Reply-To: <79209.patch.3f710c967d26@nixpkgs.nixlore.dev>
References: <79209@nixpkgs.nixlore.dev> <79209.patch.3f710c967d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79209#discussion_r376756277
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempita/default.nix b/pkgs/development/python-modules/tempita/default.nix
> @@ -1,20 +1,18 @@
> [...]
>    pname = "tempita";
>  
> -  src = fetchFromGitHub {
> -    owner = "gjhiggins";
> -    repo = "tempita";
> -    rev = "47414a7c6e46a9a9afe78f0bce2ea299fa84d10";
> -    sha256 = "0f33jjjs5rvp7ar2j6ggyfykcrsrn04jaqcq71qfvycf6b7nw3rn";
> +  src = fetchurl {

Why not `fetchFromBitbucket`?
