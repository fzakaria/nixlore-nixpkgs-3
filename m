From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xp-pen-g430: rename to pentablet-driver & 20190820 -> 1.2.13.1
Date: Sun, 03 May 2020 19:53:36 +0000
Message-ID: <86666.rc419151352@nixpkgs.nixlore.dev>
In-Reply-To: <86666.rc419150777@nixpkgs.nixlore.dev>
References: <86666@nixpkgs.nixlore.dev> <86666.rc419150777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86666#discussion_r419151352
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26346,7 +26346,9 @@ in
>  
>    bcompare = libsForQt5.callPackage ../applications/version-management/bcompare {};
>  
> -  xp-pen-g430 = libsForQt5.callPackage ../misc/drivers/xp-pen-g430 {};
> +  pentablet-driver = libsForQt5.callPackage ../misc/drivers/pentablet-driver { };
> +
> +  xp-pen-g430 = pentablet-driver; # Renamed on 2020-05-03

Oh, I'm sorry. Misread your review. Fixed.

Would an alias be preffered, or would that be better? Personally i think an alias is better, but I'm not sure what the standard is.
