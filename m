From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Get rid of systemConfig kernel parameter
Date: Thu, 20 Aug 2020 07:57:49 +0000
Message-ID: <60256.c677439869@nixpkgs.nixlore.dev>
In-Reply-To: <60256@nixpkgs.nixlore.dev>
References: <60256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60256#issuecomment-677439869
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The idea to remove systemConfig LGTM.
> 
> There are few more occurrences of "systemConfig" across the repo:
> 
> a. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/init-script/init-script-builder.sh#L52
> b. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-2-init.sh#L3
> c. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/activation-script.nix#L72
> d. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/top-level.nix#L68
> e. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/docker-container.nix#L52
> 
> Should systemConfig be removed in those too?

I think **a.** can be safely removed, because it sets `systemConfig` for stage-2, but since c4f910f55015b150bebe3d3ecdea76c1aa8bbcca this is directly substituted into stage-2 anyway. This is actually happening at **b.** and **d.**, which moved a few lines and is now [here](https://github.com/NixOS/nixpkgs/blob/6c0a602e0d3504969a29f5272ac9cc0562068cf4/nixos/modules/system/activation/top-level.nix#L64).

So **b.** and **d** are still needed, and work independent of the kernel parameter since that commit.

**c.** is similar to **b.**

**e.** moved [here](https://github.com/NixOS/nixpkgs/blob/6c0a602e0d3504969a29f5272ac9cc0562068cf4/nixos/modules/profiles/docker-container.nix#L59) and  I think is legitimate use of the `systemConfig` variable which is set up in **c.** Independent of this pr it may or may not be appropriate to document (in the configuration.nix man page) that that variable is available to activation scripts (depending on if it should be considered `public api`).

# tl;dr
I think **a.** should be removed by this pr, while all the other occurrences are not related to the kernel parameter (any more), and should be left as is.
