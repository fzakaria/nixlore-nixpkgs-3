From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx-configtool: Point exec_prefix to installed location of fcitx-remote
Date: Sun, 28 Apr 2019 17:09:16 +0000
Message-ID: <60285.rc279203361@nixpkgs.nixlore.dev>
In-Reply-To: <60285.rc279147441@nixpkgs.nixlore.dev>
References: <60285@nixpkgs.nixlore.dev> <60285.rc279147441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60285#discussion_r279203361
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

I've decided to patch CMakeLists.txt to point exec_prefix to the right place. I'll try to submit this patch upstream, but I don't know how to navigate their merge request workflow.
