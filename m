From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks-packages-updater: format output with the checkout's treefmt
Date: Wed, 16 Dec 2026 06:22:36 +0000
Message-ID: <601907.rc4941653818@nixpkgs.nixlore.dev>
In-Reply-To: <601907.patch.031e5b8dbfdd@nixpkgs.nixlore.dev>
References: <601907@nixpkgs.nixlore.dev> <601907.patch.031e5b8dbfdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601907#discussion_r4941653818
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216062236.gDkOjX9EkvLaw34u4HOEM1ZBCCdtKXG0oh5h8Ixfk50@z>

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

maybe use ROOT instead so one doesn't have to be in a nixpkgs_repo to run the tool
