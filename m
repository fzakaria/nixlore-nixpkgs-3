From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx-configtool: Point exec_prefix to installed location of fcitx-remote
Date: Sat, 18 May 2019 21:32:23 +0000
Message-ID: <60285.rc285356800@nixpkgs.nixlore.dev>
In-Reply-To: <60285.rc279147441@nixpkgs.nixlore.dev>
References: <60285@nixpkgs.nixlore.dev> <60285.rc279147441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60285#discussion_r285356800
X-GitHub-Login: telotortium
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

Opened https://gitlab.com/fcitx/fcitx-configtool/merge_requests/17 upstream.
