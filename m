From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apery: unbreak src, correct updateScript to bump cargoHash
Date: Wed, 16 Dec 2026 20:38:54 +0000
Message-ID: <603374.rc4952876753@nixpkgs.nixlore.dev>
In-Reply-To: <603374.patch.baca75b93842@nixpkgs.nixlore.dev>
References: <603374@nixpkgs.nixlore.dev> <603374.patch.baca75b93842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603374#discussion_r4952876753
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216203854.3Cc6VgkwzI4CQUwD6ZgobYQIkJs5zOcl0FROFx1Rlp0@z>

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

This is going to be awkward to access should anyone want to view the properties of this derivation. I'd prefer to replace the `src` attribute above with a `srcs` attribute, and then make the source directory consistent in a `postUnpack` hook. That also seems like a less surprising setup to me: I'd expect the source directories to be unpacked at the end of the unpack phase.
