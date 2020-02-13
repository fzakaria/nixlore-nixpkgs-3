From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Thu, 13 Feb 2020 18:44:03 +0000
Message-ID: <80037.rc379048642@nixpkgs.nixlore.dev>
In-Reply-To: <80037.patch.57b5fb15f6a0@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.patch.57b5fb15f6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r379048642
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/composer/fetchcomposer.nix b/pkgs/build-support/composer/fetchcomposer.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, composer }:
> +
> +{ name ? "composer-deps", sha256, ... } @ args:
> +stdenv.mkDerivation ({
> +  name = "${name}-vendor";
> +  nativeBuildInputs = [ composer ];
> +
> +  phases = "unpackPhase patchPhase installPhase";

```suggestion
  phases = [ "unpackPhase" "patchPhase" "installPhase" ];
```
