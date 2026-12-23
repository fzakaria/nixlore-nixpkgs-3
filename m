From: "ekzyis" <ekzyis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: remove IFD when withNyx is enabled, set sourceRoot in nix
Date: Wed, 23 Dec 2026 09:47:08 +0000
Message-ID: <605980.rc5030640340@nixpkgs.nixlore.dev>
In-Reply-To: <605980.patch.f23ecaa8ffc5@nixpkgs.nixlore.dev>
References: <605980@nixpkgs.nixlore.dev> <605980.patch.f23ecaa8ffc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605980#discussion_r5030640340
X-GitHub-Login: ekzyis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223094708.BXXxMTq-_z4NwDGGUFgrBnWhusZ3dxIkethRCh_H3GA@z>

> diff --git a/pkgs/tools/security/aflplusplus/nyx_mode/packer/packer.nix b/pkgs/tools/security/aflplusplus/nyx_mode/packer/packer.nix
> @@ -23,14 +21,11 @@ let
>      ps.jinja2
>    ]);
>  in
> -stdenv.mkDerivation {
> -  version = builtins.readFile (aflplusplus.src + "/nyx_mode/PACKER_VERSION");
> -  pname = "nyx-packer";
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "aflplusplus-${aflplusplus.version}-nyx-packer";

```suggestion
  pname = "aflplusplus-nyx-packer";
  inherit (aflplusplus) version;
```
