From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx-configtool: Point exec_prefix to installed location of fcitx-remote
Date: Sat, 27 Apr 2019 08:00:56 +0000
Message-ID: <60285.rc279147441@nixpkgs.nixlore.dev>
In-Reply-To: <60285.patch.3376f9f22d7c@nixpkgs.nixlore.dev>
References: <60285@nixpkgs.nixlore.dev> <60285.patch.3376f9f22d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60285#discussion_r279147441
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

shoulnd't this be fixed upstream instead ? it seems to be looking for fcitx `find_package(Fcitx 4.2.8 REQUIRED)` so it could use the correct path no ? https://gitlab.com/fcitx/fcitx-configtool/blob/master/CMakeLists.txt#L43
