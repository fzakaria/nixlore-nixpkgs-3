From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chemistry-related commits, jmol init, bumped pymol, avogadro and tidied up all-packages.nix
Date: Mon, 04 Dec 2017 19:00:42 +0000
Message-ID: <31876.rc154742989@nixpkgs.nixlore.dev>
In-Reply-To: <31876.patch.8b07f746a422@nixpkgs.nixlore.dev>
References: <31876@nixpkgs.nixlore.dev> <31876.patch.8b07f746a422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31876#discussion_r154742989
X-GitHub-Login: Mounium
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
> +    rev = "8ac8408ac6113d375cdcaf233f89854a23fa280c";

@Ma27 I used a non-tagged version here, because the tagged 1.2.0 one uses eigen 3.2, which is no longer packaged.
