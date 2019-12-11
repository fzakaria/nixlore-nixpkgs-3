From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 13:44:57 +0000
Message-ID: <75494.rc356605386@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356605386
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pop-gtk-theme";
> +  version = "3.1.2";
> +
> +  src = fetchurl {
> +    url    = "https://github.com/pop-os/gtk-theme/archive/${version}.tar.gz";

GitHub archives are sometimes regenerated over time and the hash changes, so you shouldn't use `fetchurl` here. Instead, use `fetchFromGitHub` or `fetchzip`.
The hash for those two fetchers needs to be computed over the content of the archive _after_ unpacking. You can precompute it with `nix-prefetch-url --type sha256 --unpack <archive_url>`
