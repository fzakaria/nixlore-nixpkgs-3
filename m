From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce-timer-plugin: init at 1.6.0
Date: Thu, 09 Feb 2017 08:36:43 +0000
Message-ID: <22563.rc100252935@nixpkgs.nixlore.dev>
In-Reply-To: <22563.patch.9fc15ff90d80@nixpkgs.nixlore.dev>
References: <22563@nixpkgs.nixlore.dev> <22563.patch.9fc15ff90d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22563#discussion_r100252935
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://xfce/src/panel-plugins/${p_name}/${ver_maj}/${name}.tar.bz2";
> +    sha256 = "0z46gyw3ihcd1jf0m5z1dsc790xv1cpi8mk1dagj3i4v14gx5mrr";
> +  };
> +  name = "${p_name}-${ver_maj}.${ver_min}";
> +
> +  buildInputs = [ pkgconfig intltool libxfce4util libxfce4ui xfce4panel

pkgconfig should be in nativeBuildInputs.
