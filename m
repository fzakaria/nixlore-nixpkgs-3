From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx-configtool: Point exec_prefix to installed location of fcitx-remote
Date: Sat, 18 May 2019 05:54:14 +0000
Message-ID: <60285.rc285330570@nixpkgs.nixlore.dev>
In-Reply-To: <60285.rc279147441@nixpkgs.nixlore.dev>
References: <60285@nixpkgs.nixlore.dev> <60285.rc279147441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60285#discussion_r285330570
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix b/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
> @@ -19,6 +19,14 @@ stdenv.mkDerivation rec {
> [...]
> +  # Point exec_prefix to installed location of fcitx-remote (in the fcitx
> +  # package).
> +  preConfigure = ''
> +    sed -ie '/^set(exec_prefix /d' CMakeLists.txt
> +    substituteInPlace config.h.in \
> +      --subst-var-by exec_prefix ${fcitx}
> +  '';
> +

It works like github you an fork from https://gitlab.com/fcitx/fcitx-configtool and generate a PR there. The fix doesn't look nixos specific so best upstream though we can carry it until then.
