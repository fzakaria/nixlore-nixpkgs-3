From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:04:27 +0000
Message-ID: <565378.rc4115626641@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115626641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927140427.5b1dgJQiSZ-FVz_4gGuR-n2sjnMklaKY32geXglii9c@z>

> diff --git a/pkgs/by-name/ds/ds4/package.nix b/pkgs/by-name/ds/ds4/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    rocmPackages.rocprim
> +    rocmPackages.rocthrust
> +    rocmPackages.rocm-runtime
> +  ];
> +
> +  rocmLibDirs = map (p: "${lib.getLib p}/lib") rocmInputs;
> +  rocmLinkFlags = lib.concatStringsSep " " (map (d: "-L${d} -Wl,-rpath,${d}") rocmLibDirs);
> +  rocmIncludeFlags = lib.concatStringsSep " " (map (p: "-I${lib.getDev p}/include") rocmInputs);

This can also be inlined
