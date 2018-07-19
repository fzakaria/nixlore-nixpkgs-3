From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Thu, 19 Jul 2018 12:25:55 +0000
Message-ID: <43692.rc203706126@nixpkgs.nixlore.dev>
In-Reply-To: <43692.patch.76999cc40e6c@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev> <43692.patch.76999cc40e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#discussion_r203706126
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchzip, atk, cairo, dmd, gdk_pixbuf, gnome3, gst_all_1, librsvg
> -, pango, pkgconfig, substituteAll, which }:
> +, pango, pkgconfig, substituteAll, which, gst_plugins_base }:

This is wrong, the derivation is using `gst-plugins-base` from `gst_all_1`. You pass in a legacy `gst-plugins-base` (thought it will not be used).
