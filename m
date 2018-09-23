From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Factoring out unfree non-redistributable vs. unfree redistributale licenses
Date: Sun, 23 Sep 2018 18:11:27 +0000
Message-ID: <47237.rc219706800@nixpkgs.nixlore.dev>
In-Reply-To: <47237.patch.430a713dda2f@nixpkgs.nixlore.dev>
References: <47237@nixpkgs.nixlore.dev> <47237.patch.430a713dda2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47237#discussion_r219706800
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -15,8 +15,14 @@
>  , limitedSupportedSystems ? [ "i686-linux" ]
>    # Strip most of attributes when evaluating to spare memory usage
>  ,  scrubJobs ? true
> -  # Attributes passed to nixpkgs. Don't build packages marked as unfree.
> -,  nixpkgsArgs ? { config = { allowUnfree = false; inHydra = true; }; }

As mentioned in the commit, I'm pretty sure Hydra is not currently working as intended, since it just says `allowUnfree = false` and the unfree detection does not distinguish between unfreeRedistributable and a generic unfree license.
