From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Sun, 09 Sep 2018 13:16:54 +0000
Message-ID: <46365.rc216157154@nixpkgs.nixlore.dev>
In-Reply-To: <46365.rc216132322@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev> <46365.rc216132322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#discussion_r216157154
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vocal/default.nix b/pkgs/applications/audio/vocal/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "needle-and-thread";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "09cm4azyaa9fmfymygf25gf0klpm5p04k6bc1i90jhw0f1im8sgl";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake

It works just fine for me:

```patch
--- a/pkgs/applications/audio/vocal/default.nix
+++ b/pkgs/applications/audio/vocal/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, vala, gtk3, libxml2, granite, webkitgtk, clutter-gtk
+{ stdenv, fetchFromGitHub, cmake, ninja, pkgconfig, vala, gtk3, libxml2, granite, webkitgtk, clutter-gtk
 , clutter-gst, libunity, libnotify, sqlite, gst_all_1, libsoup, json-glib, gnome3, gobjectIntrospection, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
@@ -16,6 +16,7 @@
 
   nativeBuildInputs = [
     cmake
+    ninja
     gobjectIntrospection
     libxml2
     pkgconfig
```
