From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apt-dater: init at 1.0.3
Date: Thu, 30 Nov 2017 07:47:04 +0000
Message-ID: <32175.rc154003886@nixpkgs.nixlore.dev>
In-Reply-To: <32175.patch.caa76194854e@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev> <32175.patch.caa76194854e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175#discussion_r154003886
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apt-dater/default.nix b/pkgs/tools/package-management/apt-dater/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "apt-dater-${version}";
> +  version = "1.0.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/DE-IBH/apt-dater/archive/v${version}.tar.gz";

github archives change over time, use fetchFromGitHub or fetchzip.
