From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Wed, 14 Apr 2021 21:26:15 +0000
Message-ID: <82131.rc613598090@nixpkgs.nixlore.dev>
In-Reply-To: <82131.patch.0afe9d1f7043@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.patch.0afe9d1f7043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r613598090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10496,6 +10490,17 @@ in
> [...]
> +  # This is for e.g. LLVM libraries on linux.
> +  gccForLibs =
> +    # with gcc-7: undefined reference to `__divmoddi4'
> +    if stdenv.targetPlatform.isi686
> +      then gcc6.cc
> +    else if stdenv.targetPlatform == stdenv.hostPlatform && targetPackages.stdenv.cc.isGNU
> +	  # Can only do this is in the native case, otherwise we might get infinite
> +	  # recursion if `targetPackages.stdenv.cc.cc` itself uses `gccForLibs`.

Mixing tabs and spaces.
