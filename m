From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: fix nspawn setup when /var is not writable
Date: Mon, 28 Dec 2026 10:11:59 +0000
Message-ID: <608391.rc5072696795@nixpkgs.nixlore.dev>
In-Reply-To: <608391.patch.6188c75704c3@nixpkgs.nixlore.dev>
References: <608391@nixpkgs.nixlore.dev> <608391.patch.6188c75704c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608391#discussion_r5072696795
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -272,6 +272,10 @@ def _init_nspawn_environment(self) -> None:
>          # check if /var/run is a symlink to /run
>          if not (os.path.exists("/var/run") and os.path.samefile("/var/run", "/run")):
>              Path("/var").mkdir(parents=True, exist_ok=True)
> +            # /var is not writable if the Nix daemon created it as the parent
> +            # of a path in `sandbox-paths`, e.g. /var/cache/ccache
> +            if not os.access("/var", os.W_OK):
> +                subprocess.run(["mount", "-t", "tmpfs", "none", "/var"], check=True)

Why `/var` and not `/var/run` only (and yell if `/var/run` exists and isn't writable because that's something you just shouldn't do).

This seems awkward to me as we'd silently erase the effects of `sandbox-paths`.
