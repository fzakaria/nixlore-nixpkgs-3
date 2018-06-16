From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: init at 0.9.514
Date: Sat, 16 Jun 2018 01:58:36 +0000
Message-ID: <42083.rc195890760@nixpkgs.nixlore.dev>
In-Reply-To: <42083.patch.9ee39c594617@nixpkgs.nixlore.dev>
References: <42083@nixpkgs.nixlore.dev> <42083.patch.9ee39c594617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42083#discussion_r195890760
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lollypop/default.nix b/pkgs/applications/audio/lollypop/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, fetchgit, meson, ninja, pkgconfig, wrapGAppsHook
> +, appstream-glib, desktop-file-utils, gobjectIntrospection
> +, python36Packages, gnome3, glib, gst_all_1 }:
> +
> +stdenv.mkDerivation rec  {  
> +  pname = "lollypop";
> +  version = "0.9.514";
> +  name = "${pname}-${version}";

`pname` is not used anywhere except here, maybe this could be `name = "lollypop-${version}";` instead?
