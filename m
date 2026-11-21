From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 21 Nov 2026 11:26:58 +0000
Message-ID: <587941.rc4652230416@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4652230416
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121112658.E3VWZlYb_Vz4otiXzDUji17e4DgHfMRI4gV5tmmjD6s@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    node scripts/package-resources.cjs output/native-resources
> +    rm output/native-resources/MusicBridge/node
> +    ln -s ${nodejs_26}/bin/node output/native-resources/MusicBridge/node
> +    cp -r output/bridge-build/MusicBridge/. output/resources/MusicBridge/
> +  '';
> +
> +  cmakeFlags = [ "-DRHINE_ENABLE_FIDELITYFX=OFF" ];
> +  enableParallelBuilding = true;

Let's use `lib.cmakeFeature` / `lib.cmakeBool` and pass `RHINE_VERSION` + `RHINE_RELEASE_BUILD` so `AppUpdater::currentVersion()` reports the packaged version. Also `enableParallelBuilding = true;` is already enabled by default by the CMake setup hook, see [the CMake hook docs](https://nixos.org/manual/nixpkgs/stable/#cmake).

```suggestion
  cmakeFlags = [
    (lib.cmakeFeature "RHINE_VERSION" finalAttrs.version)
    (lib.cmakeBool "RHINE_RELEASE_BUILD" true)
    (lib.cmakeBool "RHINE_ENABLE_FIDELITYFX" false)
  ];
```
