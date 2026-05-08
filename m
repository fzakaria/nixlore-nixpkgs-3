From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks-org: init at 15.15
Date: Fri, 08 May 2026 23:57:04 +0000
Message-ID: <518221.rc3211922362@nixpkgs.nixlore.dev>
In-Reply-To: <518221.patch.122a09c3db42@nixpkgs.nixlore.dev>
References: <518221@nixpkgs.nixlore.dev> <518221.patch.122a09c3db42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518221#discussion_r3211922362
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260508235704.24a6Va-OPE9Nrwm1S105hoLduD2DL9qC23el6b88Ia0@z>

> diff --git a/pkgs/by-name/ta/tasks-org/package.nix b/pkgs/by-name/ta/tasks-org/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    xorg.libXext
> +    xorg.libXrender
> +    xorg.libXtst
> +    xorg.libXi
> +  ];
> +
> +  sourceRoot = ".";
> +

This derivation packages a prebuilt binary tarball but doesn’t explicitly disable the configure/build phases. While stdenv will usually no-op if no `configure`/`Makefile` is present, setting `dontConfigure = true;` and `dontBuild = true;` makes the intent clear and avoids surprises if upstream adds build artifacts later.
