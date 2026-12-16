From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/packages/opengl: document Vulkan on non-NixOS
Date: Wed, 16 Dec 2026 20:52:41 +0000
Message-ID: <599127.rc4953069441@nixpkgs.nixlore.dev>
In-Reply-To: <599127.patch.5aeb9a8745aa@nixpkgs.nixlore.dev>
References: <599127@nixpkgs.nixlore.dev> <599127.patch.5aeb9a8745aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599127#discussion_r4953069441
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216205241.vIrZkRaMrjA3dzHF2y8_vVnkpPMFR7w0vtPwpQFyrtI@z>

> diff --git a/doc/packages/opengl.section.md b/doc/packages/opengl.section.md
> @@ -13,3 +13,28 @@ The NixOS desktop or other non-headless configurations are the primary target fo
> [...]
> +
> +There are two ways to make the drivers available:
> +
> +- If you have root access, populate `/run/opengl-driver` with Nixpkgs graphics drivers. For Home Manager users, the [`targets.genericLinux.gpu`](https://nix-community.github.io/home-manager/usage/gpu-non-nixos.html#sec-usage-gpu-non-nixos) option generates a setup script and a `tmpfiles.d` configuration that does this. Applications then find the drivers without being wrapped.
> +- Otherwise, launch the application with a Vulkan wrapper from [nixGL](https://github.com/nix-community/nixGL). Use `nixVulkanIntel` for Mesa drivers or `nixVulkanNvidia` for the proprietary NVIDIA driver:
> +
> +  ```ShellSession
> +  $ nix run --impure github:nix-community/nixGL#nixVulkanIntel -- <program>

shellsession is unnecessary for a single command.
