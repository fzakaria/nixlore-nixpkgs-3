From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonic-pi: 2.9.0 -> 2.10.0
Date: Mon, 03 Oct 2016 11:07:03 +0000
Message-ID: <19048.rc81530053@nixpkgs.nixlore.dev>
In-Reply-To: <19048.patch.88d68844cc9d@nixpkgs.nixlore.dev>
References: <19048@nixpkgs.nixlore.dev> <19048.patch.88d68844cc9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19048#discussion_r81530053
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -3,18 +3,16 @@
> [...]
>    name = "supercollider-${version}";
>    version = "3.7.2";
>  
> -
>    src = fetchurl {
> -    url = "https://github.com/supercollider/supercollider/releases/download/Version-${version}/SuperCollider-${version}-Source-linux.tar.bz2";
> -    sha256 = "1mybxcnl7flliz74kdfnvh18v5dwd9zbdsw2kc7wpl4idcly1n0s";
> +    url = "https://github.com/supercollider/supercollider/archive/Version-${version}.tar.gz";

I believe we can use `fetchFromGitHub` now:

``` nix
fetchFromGitHub {
  owner = "supercollider";
  repo = "supercollider";
  rev = "Version-${version}";
  sha256 = "...";
}
```
