From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 13:16:09 +0000
Message-ID: <595423.rc4811146367@nixpkgs.nixlore.dev>
In-Reply-To: <595423.patch.fde0ab39d98f@nixpkgs.nixlore.dev>
References: <595423@nixpkgs.nixlore.dev> <595423.patch.fde0ab39d98f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595423#discussion_r4811146367
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205131609.b0HJj16SIL2XqRJiJcMe0aNo7c5A1d-Ade1ijF_knXE@z>

> diff --git a/pkgs/by-name/gf/gflags/package.nix b/pkgs/by-name/gf/gflags/package.nix
> @@ -19,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  # for patchShebangs of gflags_completions.sh
> +  buildInputs = [ bashNonInteractive ];

Since `platforms` is `all`, do it like https://github.com/NixOS/nixpkgs/pull/570196 to be safe?
