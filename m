From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] linux: drop non-LTS versioned kernel attributes
Date: Thu, 03 Oct 2019 11:25:05 +0000
Message-ID: <70202.rc330989216@nixpkgs.nixlore.dev>
In-Reply-To: <70202.rc330259350@nixpkgs.nixlore.dev>
References: <70202@nixpkgs.nixlore.dev> <70202.rc330259350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70202#discussion_r330989216
X-GitHub-Login: alyssais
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

> And with that said, pre-emptively dropping attribute names does not in itself break the codified process of bringing kernel updates to the stable branch.

Yeah, exactly!  I’m all for bringing kernel updates to stable.

> what about the introduction of a new LTS? Should it skip having its versioned attribute added to all-packages, and only be the `_latest` in a transient manner until next LTS+1 is released? I figure here that the answer is simple "LTS gets their versioned attribute added".

Yes. I’d propose the following:

- When a non-LTS kernel is released, linux_latest is updated to be that kernel, but no attribute for that kernel is added.
- When an LTS kernel is released, an attribute is added, and linux_latest is updated to be an alias to that attribute.

That way, we end up with kernel upgrades in stable, which I think we all agree is a good thing, but we don’t end up with people writing configurations that break when they update their stable channel. I think that would also be a very good thing.
