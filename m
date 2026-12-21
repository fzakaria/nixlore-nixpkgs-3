From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Mon, 21 Dec 2026 04:23:49 +0000
Message-ID: <598263.rc4996947821@nixpkgs.nixlore.dev>
In-Reply-To: <598263.patch.167cf602fc76@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev> <598263.patch.167cf602fc76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#discussion_r4996947821
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221042349.orinTiTOsyGglJw6aHlNcmFZxvkYZES3N2b-1uGtRyc@z>

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -2,137 +2,230 @@
> [...]
> +      # the multi-output handling join it with the prefix.
> +      "-DCMAKE_INSTALL_LIBDIR=lib"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ "-DNFC_LINUX=ON" ];
> +    # possible redefinition of _FORTIFY_SOURCE (same workaround as nixpkgs' libfido2)
> +    hardeningDisable = [ "fortify3" ];
> +    meta = {
> +      description = "libfido2 with Token2 CCID-tunnel patches (statically linked into fido2-manage)";

```suggestion
      description = "Libfido2 with Token2 CCID-tunnel patches (statically linked into fido2-manage)";
```
`meta.description` must:
https://github.com/NixOS/nixpkgs/blob/d5d36b20d6eea24ca4d93d86806a558d85e2b4e2/pkgs/README.md?plain=1#L501
