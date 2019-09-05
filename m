From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbguard: 0.7.4 -> 0.7.5
Date: Thu, 05 Sep 2019 02:24:50 +0000
Message-ID: <68080.rc321050848@nixpkgs.nixlore.dev>
In-Reply-To: <68080.rc320640760@nixpkgs.nixlore.dev>
References: <68080@nixpkgs.nixlore.dev> <68080.rc320640760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68080#discussion_r321050848
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16527,7 +16527,7 @@ in
>  
>    upower = callPackage ../os-specific/linux/upower { };
>  
> -  usbguard = libsForQt5.callPackage ../os-specific/linux/usbguard {
> +  usbguard = callPackage ../os-specific/linux/usbguard {
>      libgcrypt = null;
>    };

Good catch, thanks! Added alias to avoid breakage for anyone using `usbguard-nox`.
