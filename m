From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] linux: drop non-LTS versioned kernel attributes
Date: Tue, 01 Oct 2019 20:59:29 +0000
Message-ID: <70202.rc330272681@nixpkgs.nixlore.dev>
In-Reply-To: <70202.rc330259350@nixpkgs.nixlore.dev>
References: <70202@nixpkgs.nixlore.dev> <70202.rc330259350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70202#discussion_r330272681
X-GitHub-Login: samueldr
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

Just verifying, [all updates should be backported](https://github.com/NixOS/nixpkgs/issues/50412#issuecomment-439258275), considering it is sometimes necessary for new hardware to work.

Anyway, yeah, this can break the workflow of someone who specifically used a versioned attribute, but this is not an issue per se. It would be an issue if there is no upgrade path to the next stable version.
