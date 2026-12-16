From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Wed, 16 Dec 2026 14:32:09 +0000
Message-ID: <598263.rc4947517919@nixpkgs.nixlore.dev>
In-Reply-To: <598263.rc4932873262@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev> <598263.rc4932873262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#discussion_r4947517919
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216143209.vA65Le34OpZmQFDl2kt2_z3jNnJFuZ3c4SWTUTCy0i8@z>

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

good point, could produce a mess during the next (auto) update, thx!
while at it: done some compact for the comment/style
