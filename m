From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 03:24:31 +0000
Message-ID: <53064.rc244658318@nixpkgs.nixlore.dev>
In-Reply-To: <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244658318
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -1,19 +1,24 @@
> [...]
>      throw "Unsupported architecture";
>  
> +  crossCompiling = stdenv.buildPlatform != stdenv.hostPlatform;
> +
>    version = (builtins.parseDrvName edk2.name).version;
>  
> -  src = edk2.src;
> +  inherit (edk2) src targetArch;

We're building firmware using `edk`, right? We should instead have:

```nix
let # just here for syntax highlighting

  inherit (buildPackages.edk2) src;
  hostArch = buildPackages.edk2.targetArch;
```

Remember the host platform is where the software runs. This UEFI firmware runs on the system the `edk2` compiler targets, not the where `edk2` itself runs. Likewise, firmware is not a compiler so it shouldn't have any `targetArch`.
