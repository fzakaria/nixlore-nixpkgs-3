From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mathematica: 11.3.0 -> 12.0.0
Date: Tue, 02 Jul 2019 14:49:36 +0000
Message-ID: <63843.rc299523730@nixpkgs.nixlore.dev>
In-Reply-To: <63843.rc298251241@nixpkgs.nixlore.dev>
References: <63843@nixpkgs.nixlore.dev> <63843.rc298251241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63843#discussion_r299523730
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +    # Fix xkeyboard config path for Qt
> +    for path in mathematica Mathematica; do
> +      sed -i -e "2iexport QT_XKB_CONFIG_ROOT=\"${xkeyboard_config}/share/X11/xkb\"\n" $path
> +    done
> +  '';
> +
> +  preFixup = ''

What is the issue with patchelf 0.9? I think you could just add `patchelfUnstable` to `nativeBuildInputs` and it should shadow the older patchelf from `stdenv`.
