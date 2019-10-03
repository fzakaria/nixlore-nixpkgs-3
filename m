From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] linux: drop non-LTS versioned kernel attributes
Date: Thu, 03 Oct 2019 02:02:13 +0000
Message-ID: <70202.rc330838901@nixpkgs.nixlore.dev>
In-Reply-To: <70202.rc330259350@nixpkgs.nixlore.dev>
References: <70202@nixpkgs.nixlore.dev> <70202.rc330259350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70202#discussion_r330838901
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

(Sorry for dumping a wall of text.)

I think it depends on what is defined as stable. Is it a stable API/ABI for Nixpkgs? Is it stability of [the release] of the software included? I don't think it's an "either/or" question. And I'm likely missing some kind of stabilities.

Since stable does not mean stale, we're handling "major upgrade" backports to stable of some subsystems from unstable. Among those there are two main kinds, security sensitive software (e.g. browsers), and updates "to make stuff work" (e.g. spotify, youtube-dl) (though those examples are more service oriented).

New kernel versions are of the "to make stuff work" kind. This is because it's been proven in the past that new stuff sometimes doesn't work right with LTS, especially when it "skips" a NixOS upgrade.

The backports process is to cherry-pick changes from unstable, generally without changes. This is the main reason I see that the process of backporting kernel upgrades and EOL removal is fine as it is.

The previous issue where I approached @NeQuissimus was to codify the approach that was observed with the previous release (18.03), and make sure that no kernel versioning regression happened. I wasn't involved with NixOS with 17.09 and prior to know whether it was the practice at that time to backport upgrades to stable that way.

Though, with that said, I do appreciate the concerns on the issue of stable ABI, and disappearing attributes. It does make it harder to make a judgement call here on the issue. And with that said, pre-emptively dropping attribute names does not in itself break the codified process of bringing kernel updates to the stable branch.

This is only the thought process I have had up to here. I don't have an answer or judgement or anything more concrete. I only know what has happened for the other releases up to now.

* * *

Partly unrelated, and likely not to be an issue, but what about the introduction of a new LTS? Should it skip having its versioned attribute added to all-packages, and only be the `_latest` in a transient manner until next LTS+1 is released? I figure here that the answer is simple "LTS gets their versioned attribute added". It's only tangentially related to the issue at hand, but something to keep in mind. I'm not sure if this muddies the waters.
