From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux_*_hardened: refactor update script
Date: Mon, 11 May 2020 12:47:38 +0000
Message-ID: <86074.rc423013807@nixpkgs.nixlore.dev>
In-Reply-To: <86074.patch.5a5a2d0342ee@nixpkgs.nixlore.dev>
References: <86074@nixpkgs.nixlore.dev> <86074.patch.5a5a2d0342ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86074#discussion_r423013807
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

Does this only work on NixOS? I feel I am missing something, I don't have `nix eval --impure`

```bash
upstream_nix on master [⇡] λ nix eval --impure 
error: unrecognised flag '--impure'
Try 'nix --help' for more information.

upstream_nix on master [⇡] λ nix --version
nix (Nix) 2.3.4
```

Makes the script go

```bash
error: `('nix', 'eval', '--impure', '--raw', '--expr', '\n            with import /opt/dev/upstream_nix {};\n            (callPackage /opt/dev/upstream_nix/pkgs/os-specific/linux/kernel/linux-4.19.nix {}).version\n        ')` failed unexpectedly
status code: 1
stdout:

stderr:
error: unrecognised flag '--impure'
Try 'nix --help' for more information.
```
