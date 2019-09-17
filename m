From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Docker-related cross-compilation fixes
Date: Tue, 17 Sep 2019 22:56:46 +0000
Message-ID: <68900.rc325420459@nixpkgs.nixlore.dev>
In-Reply-To: <68900.patch.c59e9a0ce51f@nixpkgs.nixlore.dev>
References: <68900@nixpkgs.nixlore.dev> <68900.patch.c59e9a0ce51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68900#discussion_r325420459
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -82,12 +82,22 @@ rec {
> [...]
> +      })
> +    ];
> +
>      # Optimizations break compilation of libseccomp c bindings
>      hardeningDisable = [ "fortify" ];
>  
> -    nativeBuildInputs = [ pkgconfig ];
> +    inherit (go.nativeDrv or go) GOOS GOARCH;

Same issue with `.nativeDrv` here.
