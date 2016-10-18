From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 4.8-rc6 -> 4.9-rc1
Date: Tue, 18 Oct 2016 15:20:40 +0000
Message-ID: <19652.rc83879323@nixpkgs.nixlore.dev>
In-Reply-To: <19652.patch.51c9c2f8515b@nixpkgs.nixlore.dev>
References: <19652@nixpkgs.nixlore.dev> <19652.patch.51c9c2f8515b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19652#discussion_r83879323
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -180,7 +180,7 @@ with stdenv.lib;
>    VGA_SWITCHEROO y # Hybrid graphics support
>    DRM_GMA600 y
>    DRM_GMA3600 y
> -  ${optionalString (versionAtLeast version "4.5") ''
> +  ${optionalString (versionAtLeast version "4.5" && (versionOlder version "4.9")) ''

torvalds/linux@c64474e4f72f21aec4ae27eab39b563cfd25561d
