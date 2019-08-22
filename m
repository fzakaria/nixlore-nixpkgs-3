From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk-vnc:_0.9.0_=E2=86=92_1.0.0?=
Date: Thu, 22 Aug 2019 21:25:12 +0000
Message-ID: <67255.rc316891792@nixpkgs.nixlore.dev>
In-Reply-To: <67255.rc316875661@nixpkgs.nixlore.dev>
References: <67255@nixpkgs.nixlore.dev> <67255.rc316875661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67255#discussion_r316891792
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gtk-vnc/default.nix b/pkgs/tools/admin/gtk-vnc/default.nix
> @@ -1,29 +1,59 @@
> [...]
> +    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> +    sha256 = "1060ws037v556rx1qhfrcg02859rscksrzr8fq11himdg4d1y6m8";
>    };
>  
> -  nativeBuildInputs = [
> -    python3 pkgconfig intltool libtool gobject-introspection vala
> +  patches = [
> +    (fetchpatch {

Yay, I always ask other people for that but keep forgetting it myself :stuck_out_tongue:
