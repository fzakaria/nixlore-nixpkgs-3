From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks-packages-updater: format output with the checkout's treefmt
Date: Mon, 21 Dec 2026 18:37:20 +0000
Message-ID: <601907.rc5006108947@nixpkgs.nixlore.dev>
In-Reply-To: <601907.rc4941633778@nixpkgs.nixlore.dev>
References: <601907@nixpkgs.nixlore.dev> <601907.rc4941633778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601907#discussion_r5006108947
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221183720.ob7k4Lb9n2GzRCdlg3myWnmkPOW0wKEEcpAMJnD21b0@z>

> diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
> @@ -497,7 +493,57 @@ def run_luarocks(cmd: list[str]) -> str:
> [...]
> +    if not body.startswith(prefix):
> +        raise ValueError(f"Formatted output missing attribute {attr_name}")
> +    return body.removeprefix(prefix).strip() + "\n\n"
> +
> +
> +def format_nix(content: str, formatter: list[str]) -> str:
> +    # Nixpkgs' treefmt runs nixf-diagnose --auto-fix, which repairs some syntax
> +    # errors instead of rejecting them.

Per-package validation was already there (#574856) because `luarocks nix` can exit 0 with malformed output or prefetch diagnostics on stdout.

With `ci/treefmt.nix`, `nixf-diagnose --auto-fix` runs before `nixfmt` and silently repairs some parse errors (e.g. inserting a missing `;` and exiting 0), so `nix-instantiate --parse` keeps strict syntax checking. The undefined-variable check is lexical scope within the generated file (`sema-undefined-variable`, e.g. stray text or a missing `callPackage` arg), not nixpkgs eval, so formatting per package keeps a bad row from breaking the whole file.
