From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks-packages-updater: format output with the checkout's treefmt
Date: Mon, 21 Dec 2026 18:37:28 +0000
Message-ID: <601907.rc5006110401@nixpkgs.nixlore.dev>
In-Reply-To: <601907.rc4941653818@nixpkgs.nixlore.dev>
References: <601907@nixpkgs.nixlore.dev> <601907.rc4941653818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601907#discussion_r5006110401
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
> @@ -257,35 +266,19 @@ def update(self, args):
> [...]
> -            f.write(FOOTER)
> -            f.flush()
> -
> -            subprocess.run(["nixfmt", f.name], check=True)
> +    def _nix_formatter(self, outfile: str | Path) -> list[str]:
> +        assert self.nixpkgs_repo is not None
> +        assert self.nixpkgs_repo.working_tree_dir is not None
> +        return nix_formatter(Path(self.nixpkgs_repo.working_tree_dir), Path(outfile))

`ROOT` is derived from `updater.py`'s path, so when installed it points into `/nix/store/.../site-packages` (and `pkgs/by-name/lu` in-tree), not the target checkout.

`self.nixpkgs_repo` is already opened in `nixpkgs_plugin_update` from `--nixpkgs`/`cwd` for any git repo; in a non-nixpkgs repo `ci/treefmt.nix` won't exist, so it falls back to `nixfmt`. I can swap the `assert`s for a `nixfmt` fallback if `self.nixpkgs_repo` is `None`.
