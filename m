From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] linux: drop non-LTS versioned kernel attributes
Date: Wed, 02 Oct 2019 19:20:16 +0000
Message-ID: <70202.rc330727157@nixpkgs.nixlore.dev>
In-Reply-To: <70202.rc330259350@nixpkgs.nixlore.dev>
References: <70202@nixpkgs.nixlore.dev> <70202.rc330259350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70202#discussion_r330727157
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

Hm, I previously had a discussion on the same topic, with the conclusion that backporting the latest kernels, thus ensuring dropping EOL'd kernels won't revert `_latest` to a prior version was the way to go. That was before pinging @NeQuissimus on the topic.

I think we may need to revise the phrasing to drop the kernel example since we have a (de facto, I see) process to handle it.

Additionally, writing down the fact that the versioned kernel attributes and kernel upgrades are to be backported would be needed, I think.

And furthermore, we may want to codify the fact that the versioned kernel attributes will be dropped on EOL, both from stable and unstable when it happens.

Thoughts?
