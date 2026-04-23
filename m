From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.1
Date: Thu, 23 Apr 2026 23:41:06 +0000
Message-ID: <411219.rc3134578768@nixpkgs.nixlore.dev>
In-Reply-To: <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev> <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#discussion_r3134578768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260423234106.WeWvd-UwDOamqQKlTbd27tKoQasTmcaIf4Et9kiWVEg@z>

> diff --git a/pkgs/by-name/mo/mongoc/package.nix b/pkgs/by-name/mo/mongoc/package.nix
> @@ -10,19 +10,30 @@
> [...]
> -stdenv.mkDerivation (finalAttrs: {
> +let
> +  hashes = {
> +    "1.30.8" = "sha256-gdng/aVri59LkHTX+CZqSa9rQ/29EAai3DPXsWm+4HM=";
> +    "2.3.0" = "sha256-B9RjLAo8+4t5zKqrbGHBiNrFDzPX1pLG/7dLhSEl+yw=";
> +  };
> +in
> +stdenv.mkDerivation rec {

We want to keep finalAttrs
