From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 07 Sep 2025 02:01:08 +0000
Message-ID: <432526.rc2328440336@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r2328440336
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250907020108.Y8pZxH2cRaTXh94y-FDuAWLRBbgXyyVCn7zJeJ8CFtA@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    libuuid
> +    tinyxml-2
> +    urdfdom
> +  ];
> +
> +  cmakeFlags = [
> +    "-DUSE_INTERNAL_URDF=ON"
> +    "-DBUILD_TESTING=ON"

```suggestion
    (lib.cmakeBool "USE_INTERNAL_URDF" true)
    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
```

Also, you're missing the test phase where the checks are actually run
