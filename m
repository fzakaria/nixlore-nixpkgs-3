From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chemistry-related commits, jmol init, bumped pymol, avogadro and tidied up all-packages.nix
Date: Mon, 27 Nov 2017 11:56:52 +0000
Message-ID: <31876.rc153176698@nixpkgs.nixlore.dev>
In-Reply-To: <31876.rc152494216@nixpkgs.nixlore.dev>
References: <31876@nixpkgs.nixlore.dev> <31876.rc152494216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31876#discussion_r153176698
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/avogadro/default.nix b/pkgs/applications/science/chemistry/avogadro/default.nix
> @@ -1,11 +1,13 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/avogadro/${name}.tar.bz2";
> -    sha256 = "050ag9p4vg7jg8hj1wqfv7lsm6ar2isxjw2vw85s49vsl7g7nvzy";
> +  src = fetchFromGitHub {
> +    owner = "cryos";
> +    repo = "avogadro";
> +    rev = "92e20f0072c51badd0849eb354b5cf4bfd05e6a3";

just personal taste, but pinning a package to a git tag explicitly shows me that this no random/unstable stuff from GitHub :-)
