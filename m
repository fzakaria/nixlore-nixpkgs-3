From: "ekzyis" <ekzyis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: remove IFD when withNyx is enabled, set sourceRoot in nix
Date: Wed, 23 Dec 2026 09:43:27 +0000
Message-ID: <605980.rc5030595146@nixpkgs.nixlore.dev>
In-Reply-To: <605980.patch.f23ecaa8ffc5@nixpkgs.nixlore.dev>
References: <605980@nixpkgs.nixlore.dev> <605980.patch.f23ecaa8ffc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605980#discussion_r5030595146
X-GitHub-Login: ekzyis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223094327.8c3PNhKCkEESw3bdwz2SU8l-giLHimaCgN8BB3OCxA8@z>

> diff --git a/pkgs/tools/security/aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix b/pkgs/tools/security/aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix
> @@ -14,14 +13,11 @@
>  # this derivation assumes x86_64-linux
>  assert stdenv.targetPlatform.system == "x86_64-linux";
>  
> -stdenv.mkDerivation {
> -  version = builtins.readFile (aflplusplus.src + "/nyx_mode/QEMU_NYX_VERSION");
> -  pname = "QEMU-Nyx";
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "aflplusplus-${aflplusplus.version}-qemu-nyx";

```suggestion
  pname = "aflplusplus-qemu-nyx";
  inherit (aflplusplus) version;
```
