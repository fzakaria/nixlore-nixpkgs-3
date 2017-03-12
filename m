From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DUP: Add a script that "diffs" nix environment generations
Date: Sun, 12 Mar 2017 23:32:58 +0000
Message-ID: <23414.rc105572590@nixpkgs.nixlore.dev>
In-Reply-To: <23414.patch.d9f46aa58a3e@nixpkgs.nixlore.dev>
References: <23414@nixpkgs.nixlore.dev> <23414.patch.d9f46aa58a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23414#discussion_r105572590
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-diff.sh b/maintainers/scripts/nix-diff.sh
> @@ -0,0 +1,120 @@
> [...]
> +# The example shows that as of generation 92 and since generation 90,
> +# gnumake-4.2.1 and gnumake-4.2.1-doc have been installed, while htmldoc-1.8.29
> +# has been removed
> +################################################################################
> +
> +usage() {
> +    cat <<EOF >&2
> +usage: nix-diff.sh [-h] parent [child]

This relies on env-manifest.nix, I think `nix-env-diff` or something would a better name.
