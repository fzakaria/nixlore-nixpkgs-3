From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 01:11:47 +0000
Message-ID: <85827.rc551080470@nixpkgs.nixlore.dev>
In-Reply-To: <85827.patch.e9868c1ac77b@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.patch.e9868c1ac77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551080470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -0,0 +1,13 @@
> +{ callPackage
> +, doCheck ? true
> +}:
> +let
> +  resholve = callPackage ./resholve.nix { inherit doCheck; };
> +  resholvePackage =
> +    callPackage ./resholve-package.nix { inherit resholve; };

Please move this into ``pkgs/build-support/resholve.nix``.
