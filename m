From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] linux: drop non-LTS versioned kernel attributes
Date: Thu, 03 Oct 2019 11:19:32 +0000
Message-ID: <70202.rc330987308@nixpkgs.nixlore.dev>
In-Reply-To: <70202.rc330259350@nixpkgs.nixlore.dev>
References: <70202@nixpkgs.nixlore.dev> <70202.rc330259350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70202#discussion_r330987308
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15898,19 +15891,14 @@ in
> [...]
>    linuxPackages_mptcp = linuxPackagesFor pkgs.linux_mptcp;
>    linuxPackages_rpi = linuxPackagesFor pkgs.linux_rpi;
>    linuxPackages_4_4 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_4);
>    linuxPackages_4_9 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_9);
>    linuxPackages_4_14 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_14);
>    linuxPackages_4_19 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_19);
> -  linuxPackages_5_2 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_5_2);
> -  linuxPackages_5_3 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_5_3);

> New kernel versions are of the "to make stuff work" kind. This is because it's been proven in the past that new stuff sometimes doesn't work right with LTS, especially when it "skips" a NixOS upgrade.

That is what users could use the `_latest` kernel for. With that attribute we can provide access to the latest kernel for the latest hardware, without guaranteeing/suggesting support for any particular non-lts kernel version. If users just pin at some version that works now and then forget about it, that may lead to security issues that won't be fixed.
