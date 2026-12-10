From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {llvmPackages.{compiler-rt,libcxx,libunwind},windows.mingw_w64}: enable ARM64X
Date: Thu, 10 Dec 2026 11:07:54 +0000
Message-ID: <599956.rc4871324804@nixpkgs.nixlore.dev>
In-Reply-To: <599956.patch.d865cb78d7bf@nixpkgs.nixlore.dev>
References: <599956@nixpkgs.nixlore.dev> <599956.patch.d865cb78d7bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599956#discussion_r4871324804
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210110754.lnSA5wMCw_GeGudd0cTb9YYdsGMONCD3oxG36338T1c@z>

> diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
> @@ -11,6 +12,22 @@ stdenv.mkDerivation {
> [...]
> +      url = "https://github.com/mingw-w64/mingw-w64/commit/4363da82f4ae53341c19c80deef80f84e7b19d79.patch?full_index=1";
> +      hash = "sha256-EHh76UN0JNMB2zCpF3b6TZT4kGRcAN+3ThpsVZXEkhs=";
> +    })
> +    (fetchpatch2 {
> +      url = "https://github.com/mingw-w64/mingw-w64/commit/901eef48e306bc69d9687f3aa3c0629da967a788.patch?full_index=1";
> +      hash = "sha256-/IdqJkM9hKBXqnq8h34AjJuLQSOr8PMl0bO/EBr+CQ4=";
> +    })
> +  ];

Is there a planned backport or newer release that adds this upstream?
