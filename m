From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Fri, 07 Aug 2026 14:30:56 +0000
Message-ID: <432526.rc3736480911@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r3736480911
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260807143056.riT9MxM8UZej5s6c6HKL4wOyzGGpBuFoF9wdkD5fA1g@z>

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
    (lib.cmakeBool "BUILD_TESTING" true)
```
