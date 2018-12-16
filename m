From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Sun, 16 Dec 2018 18:58:16 +0000
Message-ID: <52021.rc241991854@nixpkgs.nixlore.dev>
In-Reply-To: <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev> <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#discussion_r241991854
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dontAddPrefix = true;
> +
> +  makeFlags = [ "HOME=$(out)" "RSC_PATH=$(out)/fltrator"];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    cp rsc/fltrator.desktop $out/share/applications
> +    cp rsc/fltrator-128.png $out/fltrator/icon.png

Icons should go to `$out/share/icons/hicolor/128x128/apps` as per [icon-theme-spec](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html).
