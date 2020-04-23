From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Thu, 23 Apr 2020 02:33:14 +0000
Message-ID: <84117.rc413464328@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc413447698@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc413447698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r413464328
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

> Why not use fetchFromGithub with fetchSubmodules?

I didn't know that made a difference, as this already fetches the submodules. Is `fetchFromGithub` preferred?

> The libressl issue seems to have been fixed by yuzu-emu/yuzu#3675. That also allows us to use more dependencies from nixpkgs so we should include that.

I wanted to check that out as well, but Linux compilation on master is currently so I couldn't really play with it. the rev this is using doesn't have the PR merged yet.
