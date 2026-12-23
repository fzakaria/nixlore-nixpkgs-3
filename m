From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: remove IFD when withNyx is enabled, set sourceRoot in nix
Date: Wed, 23 Dec 2026 23:48:40 +0000
Message-ID: <605980.rc5040033543@nixpkgs.nixlore.dev>
In-Reply-To: <605980.rc5036999726@nixpkgs.nixlore.dev>
References: <605980@nixpkgs.nixlore.dev> <605980.rc5036999726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605980#discussion_r5040033543
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix b/pkgs/tools/security/aflplusplus/nyx_mode/QEMU-Nyx/qemu-nyx.nix
> @@ -14,14 +13,11 @@
>  # this derivation assumes x86_64-linux
>  assert stdenv.targetPlatform.system == "x86_64-linux";
>  
> -stdenv.mkDerivation {
> -  version = builtins.readFile (aflplusplus.src + "/nyx_mode/QEMU_NYX_VERSION");
> -  pname = "QEMU-Nyx";
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "aflplusplus-qemu-nyx";

nice catch, sorry about it, it's fixed now
