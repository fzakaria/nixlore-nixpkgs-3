From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025-2 -> 2026
Date: Thu, 03 Dec 2026 12:21:28 +0000
Message-ID: <596822.rc4784581431@nixpkgs.nixlore.dev>
In-Reply-To: <596822.patch.7697ffb258b1@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev> <596822.patch.7697ffb258b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822#discussion_r4784581431
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203122128.AWdtJyYfnhoOitjBePa2cepWJq5kUeIOIbYJbEJzpBY@z>

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -25,13 +23,24 @@
> [...]
> +    finalAttrs: previousAttrs: {
> +      version = "0.15.2";
> +      src = fetchurl {
> +        url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
> +        hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
> +      };
> +    }
> +  );

The patchelf 0.19 version bump has been reverted in 26.11 and unstable, so this is unneeded.
