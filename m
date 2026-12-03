From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025-2 -> 2026
Date: Thu, 03 Dec 2026 12:19:40 +0000
Message-ID: <596822.rc4784560201@nixpkgs.nixlore.dev>
In-Reply-To: <596822.patch.7697ffb258b1@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev> <596822.patch.7697ffb258b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822#discussion_r4784560201
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203121940.aaoc3jdDiSfW6zuAL3eRkZwb5hvXxBo5iNqEy_CQJPU@z>

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -60,107 +69,58 @@ let
> [...]
> -        postInstall = ''
> -          mv $out/bin/vampire_rel $out/bin/vampire
> -        '';
> -
> -        cmakeFlags = old.cmakeFlags ++ [
> -          (lib.cmakeFeature "CMAKE_BUILD_HOL" "On")
> -        ];
> -      });

As I noted in #579996, vampire 4.8Ho4Sledgahammer is still being bundled in Isabelle, at least in isabelle2026 for arm linux. 5.1.0 does add HOL support, but I'm not confident that it will provide the same results, and so I'd prefer if we still used the old version.
