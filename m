From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apery: unbreak src, correct updateScript to bump cargoHash
Date: Thu, 17 Dec 2026 12:57:23 +0000
Message-ID: <603374.rc4962473601@nixpkgs.nixlore.dev>
In-Reply-To: <603374.rc4952876753@nixpkgs.nixlore.dev>
References: <603374@nixpkgs.nixlore.dev> <603374.rc4952876753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603374#discussion_r4962473601
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
> @@ -27,6 +28,18 @@ rustPlatform.buildRustPackage {
> [...]
>    doInstallCheck = true;
> +  preInstallCheck =
> +    let
> +      # This release bundles eval file version 20190617, the same one used in development version
> +      lastRelease = fetchzip {
> +        url = "https://github.com/HiraokaTakuya/apery_rust/releases/download/v2.0.0/apery_2.0.0.zip";
> +        hash = "sha256-qqlKnQYE5c1LIQE6AP1ONSUjWbPzbAQFpmAscPyo6FE=";
> +      };

I hadn't considered using `srcs` and `postUnpack` here :+1: 

Updated in https://github.com/NixOS/nixpkgs/pull/603374/commits/634008b0bcb9a37ac34d41354459defb2483cd1a
