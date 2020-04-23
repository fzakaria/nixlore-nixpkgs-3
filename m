From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Thu, 23 Apr 2020 01:42:55 +0000
Message-ID: <84117.rc413447698@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r413447698
X-GitHub-Login: jtojnar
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

Why not use `fetchFromGithub` with `fetchSubmodules`? Hopefullly, the submodules will not even be necessary with https://github.com/yuzu-emu/yuzu/pull/3675.
