From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks-packages-updater: format output with the checkout's treefmt
Date: Wed, 16 Dec 2026 06:20:03 +0000
Message-ID: <601907.rc4941633778@nixpkgs.nixlore.dev>
In-Reply-To: <601907.patch.031e5b8dbfdd@nixpkgs.nixlore.dev>
References: <601907@nixpkgs.nixlore.dev> <601907.patch.031e5b8dbfdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601907#discussion_r4941633778
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216062003.Vgujj5a3TAi-m7hWz9h-CdlAnFCnht7UuwPF-LRpyKo@z>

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

I am a bit skeptical about this: we generate the code so there shouldn't be any errors in the first place ? 

In the PR description you (claude ?) write:

> nixf-diagnose rejects expressions nixfmt accepts, such as ones with undefined variables. 

Does  this refers to a new version of a lua package, with new dependencies that would be non existent ? seems like nixf-diagnose  would miss the context to detect this so. Can the comment be more helpful than "some syntax"
