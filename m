From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Tue, 15 Dec 2026 16:28:09 +0000
Message-ID: <598263.rc4932873262@nixpkgs.nixlore.dev>
In-Reply-To: <598263.patch.7c81d36df832@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev> <598263.patch.7c81d36df832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#discussion_r4932873262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215162809.Cwq4hgGqEusQo_UHBqNUvTjZsW36HneNknUSgeDASgU@z>

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -2,137 +2,278 @@
> [...]
> +      license = lib.licenses.bsd2;
> +      platforms = lib.platforms.linux;
> +    };
> +  });
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "fido2-manage";
> +  version = "0.2.3";

Should we not move this version number in the let in and dedupe it with fido2ManSrc ?
