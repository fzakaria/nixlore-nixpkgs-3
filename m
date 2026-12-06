From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Sun, 06 Dec 2026 21:44:54 +0000
Message-ID: <598263.rc4819013347@nixpkgs.nixlore.dev>
In-Reply-To: <598263.patch.7c81d36df832@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev> <598263.patch.7c81d36df832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#discussion_r4819013347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206214454.s7fI7g_73JjS-R55m50MIdPTqYLJ9XyRL4NjnJzS83M@z>

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -2,137 +2,277 @@
> [...]
> +      "-DBUILD_EXAMPLES=OFF"
> +      "-DBUILD_MAN_PAGES=OFF"
> +      "-DUSE_PCSC=ON"
> +      "-DBUILD_STATIC_LIBS=ON"
> +      "-DBUILD_SHARED_LIBS=OFF"
> +      "-DCMAKE_INSTALL_LIBDIR=lib"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ "-DNFC_LINUX=ON" ];

Please use the cmake helper functions under lib.
