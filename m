From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-extlinux-compatible: generate build-time and host-time extlinux builders
Date: Fri, 27 Sep 2019 00:53:03 +0000
Message-ID: <69548.rc328879309@nixpkgs.nixlore.dev>
In-Reply-To: <69548.patch.9b32e9fe3a37@nixpkgs.nixlore.dev>
References: <69548@nixpkgs.nixlore.dev> <69548.patch.9b32e9fe3a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69548#discussion_r328879309
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
> @@ -38,7 +40,12 @@ in
> [...]
>  
>    config = mkIf cfg.enable {
> -    system.build.installBootLoader = "${builder} -g ${toString cfg.configurationLimit} -t ${timeoutStr} -c";
> +    system.build = let
> +      makeInstaller = b: "${b} -g ${toString cfg.configurationLimit} -t ${timeoutStr} -c";
> +    in {
> +      installBootLoader = makeInstaller builder;
> +      installBootLoaderNative = makeInstaller nativeBuilder;

Shouldn't this be used somewhere else in NixOS?
