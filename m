From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/usbguard: create package and module
Date: Fri, 18 Aug 2017 11:41:23 +0000
Message-ID: <28363.rc133939181@nixpkgs.nixlore.dev>
In-Reply-To: <28363.rc133889363@nixpkgs.nixlore.dev>
References: <28363@nixpkgs.nixlore.dev> <28363.rc133889363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28363#discussion_r133939181
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12689,6 +12689,16 @@ with pkgs;
>  
>    upstart-check-config = callPackage ../os-specific/linux/upstart/check-config.nix {};
>  
> +  usbguard = usbguard_libgcrypt;
> +
> +  usbguard_libgcrypt = libsForQt5.callPackage ../os-specific/linux/usbguard {
> +    libsodium = null;

The only advantage I saw was to be able to choose. One of them can be removed without loosing any functionality. IIRC they are only used for hashing.
