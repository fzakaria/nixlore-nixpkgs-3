From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: fix rofi-theme-selector by setting $XDG_DATA_DIRS
Date: Sun, 01 Sep 2019 09:29:46 +0000
Message-ID: <67846.rc319751202@nixpkgs.nixlore.dev>
In-Reply-To: <67846.patch.3da4caa8f870@nixpkgs.nixlore.dev>
References: <67846@nixpkgs.nixlore.dev> <67846.patch.3da4caa8f870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67846#discussion_r319751202
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -19,11 +19,16 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ autoreconfHook pkgconfig makeWrapper ];
>    buildInputs = [ libxkbcommon pango cairo git bison flex librsvg check
>      libstartup_notification libxcb xcbutil xcbutilwm xcbutilxrm which
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/rofi-theme-selector \
> +      --set XDG_DATA_DIRS $out/share

Any reason to not prefix XDG_DATA_DIRS (`--prefix XDG_DATA_DIRS : $out/share`)?
