From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: init at v1.1
Date: Wed, 03 May 2017 13:18:53 +0000
Message-ID: <25480.rc114541216@nixpkgs.nixlore.dev>
In-Reply-To: <25480.patch.c6385eb0f58d@nixpkgs.nixlore.dev>
References: <25480@nixpkgs.nixlore.dev> <25480.patch.c6385eb0f58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25480#discussion_r114541216
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  
> +  # This can be enabled, but it will exhause virtual memory on most machines.
> +  enableParallelBuilding = false;
> +
> +  hardeningDisable = [ "all" ];
> +
> +  meta = {
> +    description = "A library for computer-vision scientists and targeted fort the Multiple View Geometry community";

Small typo here with "for"(t). I'll remove this in another PR to avoid an entire recompile of OpenMVG on a single thread (don't want to exhaust your virtual memory on the testing machine).
