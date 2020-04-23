From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Thu, 23 Apr 2020 02:52:30 +0000
Message-ID: <84117.rc413470435@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc413447698@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc413447698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r413470435
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, useVulkan ? true, vulkan-loader, vulkan-headers
> +}:
> +
> +mkDerivation rec {
> +  pname = "yuzu-mainline";
> +  version = "unstable-2020-04-13";
> +
> +  # Submodules

> It results in slightly cleaner expression (but uses fetchgit internally)-

Alright, will switch over tomorrow (No pun intended).

> Is there an upstream issue for that?

[Yes](https://github.com/yuzu-emu/yuzu/issues/3754), should be a quick and easy fix.
