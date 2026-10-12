From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Mon, 12 Oct 2026 18:39:50 +0000
Message-ID: <572500.rc4251257276@nixpkgs.nixlore.dev>
In-Reply-To: <572500.rc4238389530@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.rc4238389530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4251257276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012183950.zD1EdzCZm_zs8LSefSxXIG1tUpMQarS-jyvlbP_o3Rk@z>

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -28,42 +31,67 @@ let
> [...]
> +  env.OPENSSL_NO_VENDOR = 1;
>  
> -  vendorHash = "sha256-HAWobIcqwHL7jgawpOk1ZNx6vG8NApF5Nn60eZ9Fc1c=";
> +  # cmake is only needed by the zlib-ng build of libz-sys
> +  dontUseCmakeConfigure = true;
> +
> +  # Cargo is invoked by the upstream Makefile
> +  dontCargoBuild = true;

You are sure it sets also build cores and other options set by our hooks?
