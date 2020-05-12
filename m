From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux_*_hardened: refactor update script
Date: Tue, 12 May 2020 12:36:26 +0000
Message-ID: <86074.rc423697581@nixpkgs.nixlore.dev>
In-Reply-To: <86074.rc423013807@nixpkgs.nixlore.dev>
References: <86074@nixpkgs.nixlore.dev> <86074.rc423013807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86074#discussion_r423697581
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
> @@ -0,0 +1,277 @@
> [...]
> +    if filename_match:
> +        nix_version_expr = f"""
> +            with import {NIXPKGS_PATH} {{}};
> +            (callPackage {NIXPKGS_KERNEL_PATH / filename} {{}}).version
> +        """
> +        kernel_version = parse_version(
> +            run(
> +                "nix", "eval", "--impure", "--raw", "--expr", nix_version_expr,

It does, I will push this along with kernel patch updates :)
