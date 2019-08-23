From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boot.kernelPackages: check for conflicts
Date: Fri, 23 Aug 2019 06:18:35 +0000
Message-ID: <58207.rc316987292@nixpkgs.nixlore.dev>
In-Reply-To: <58207.rc268458132@nixpkgs.nixlore.dev>
References: <58207@nixpkgs.nixlore.dev> <58207.rc268458132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58207#discussion_r316987292
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -36,6 +36,7 @@ in
>  
>      boot.kernelPackages = mkOption {
>        default = pkgs.linuxPackages;
> +      type = types.unspecified // { merge = mergeEqualOption; };

@joachifm @teto  really added this patch?
```
diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 626d8b1d2bd..2b00a015e3d 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -10,7 +10,7 @@ with lib;
     maintainers = [ maintainers.joachifm ];
   };

-  boot.kernelPackages = mkDefault pkgs.linuxPackages_hardened;
+  boot.kernelPackages = mkOverride 1500 pkgs.linuxPackages_hardened;

   nix.allowedUsers = mkDefault [ "@users" ];
```
With this patch, the nixops correct works.
