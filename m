From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 13:42:58 +0000
Message-ID: <75494.rc356604389@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356604389
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +, pkgconfig
> +, sassc
> +, gtk3
> +, inkscape
> +, optipng
> +, gnome3
> +, gtk-engine-murrine
> +}:

According to the [`README.md`](https://github.com/pop-os/gtk-theme/blob/d485d9aa2cf732c691260b29385807ab99b48e03/README.md#required-components) it depends on `gtk2-engines-pixbuf` too. Therefore `gdk-pixbuf` and `librsvg` should be added here and to `buildInputs`.
