From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.openmsx: init at 0-unstable-2026-12-23
Date: Fri, 01 Jan 2027 23:55:44 +0000
Message-ID: <610104.rc5119601821@nixpkgs.nixlore.dev>
In-Reply-To: <610104.rc5117226542@nixpkgs.nixlore.dev>
References: <610104@nixpkgs.nixlore.dev> <610104.rc5117226542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610104#discussion_r5119601821
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretroPackages/cores/openmsx.nix b/pkgs/by-name/li/libretroPackages/cores/openmsx.nix
> @@ -0,0 +1,100 @@
> [...]
> +    rev = "02184f72dfb1e4ee13a403f95eedd2ee79eb76d0";
> +    hash = "sha256-xNxKkw7S8jLk8fHwejNbQ7rVhkJzILmJGgCTo780sk4=";
> +  };
> +
> +  # Shut down Tcl before the core is unloaded, otherwise RetroArch hangs on exit
> +  postPatch = ''
> +    substituteInPlace src/libretro/LibretroCore.cc \
> +      --replace-fail "void retro_deinit() {}" "void retro_deinit() { Tcl_Finalize(); }"

Sure, I'm submitting that fix upstream so we can get it via future updates. It works, just hangs in certain situations and requires a retroarch restart.
