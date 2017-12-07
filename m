From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apt-dater: init at 1.0.3
Date: Thu, 07 Dec 2017 09:28:55 +0000
Message-ID: <32175.rc155468283@nixpkgs.nixlore.dev>
In-Reply-To: <32175.patch.caa76194854e@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev> <32175.patch.caa76194854e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175#discussion_r155468283
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apt-dater/default.nix b/pkgs/tools/package-management/apt-dater/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "apt-dater-${version}";
> +  version = "1.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "DE-IBH";
> +    repo = "apt-dater";
> +    rev = "v1.0.3";

Please change this to ```rev = "v${version}";```
