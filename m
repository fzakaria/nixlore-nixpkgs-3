From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: init at v1.1
Date: Fri, 05 May 2017 13:23:32 +0000
Message-ID: <25480.rc114994547@nixpkgs.nixlore.dev>
In-Reply-To: <25480.rc114994402@nixpkgs.nixlore.dev>
References: <25480@nixpkgs.nixlore.dev> <25480.rc114994402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25480#discussion_r114994547
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  configurePhase = ''
> +    cmake ./src -DCMAKE_INSTALL_PREFIX=$out -DCMAKE_BUILD_TYPE=Release $cmakeFlags
> +  '';
> +  
> +  # This can be enabled, but it will exhause virtual memory on most machines.
> +  enableParallelBuilding = false;
> +
> +  hardeningDisable = [ "all" ];

Without `hardeningDisable`, certain flags are passed to the compile that break the build (primarily string format errors)
