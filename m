From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequeler: init at 0.5.3
Date: Sat, 24 Feb 2018 15:18:14 +0000
Message-ID: <35472.c368235256@nixpkgs.nixlore.dev>
In-Reply-To: <35472@nixpkgs.nixlore.dev>
References: <35472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35472#issuecomment-368235256
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was my attempt at packaging it few days ago:

```patch
--- /dev/null
+++ b/pkgs/applications/misc/sequeler/default.nix
@@ -0,0 +1,55 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, ninja
+, pkgconfig
+, vala
+, gettext
+, libxml2
+, gobjectIntrospection
+, wrapGAppsHook
+, gtk3
+, glib
+, granite
+, gnome3
+}:
+
+stdenv.mkDerivation rec {
+  name = "sequeler-${version}";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "Alecaddd";
+    repo = "sequeler";
+    rev = "v${version}";
+    sha256 = "1gphmd56kib757rwblsx9m2a4qqbm6pm9bjj8mh5xcc9jhws9vrj";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkgconfig
+    vala
+    gobjectIntrospection
+    gettext
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    granite
+    gnome3.libgee
+    libxml2 # required by libgda
+    gnome3.libgda
+    gnome3.gtksourceview
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Friendly SQL Client";
+    homepage =  https://github.com/Alecaddd/sequeler;
+    maintainers = with maintainers; [ jtojnar ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4606,6 +4606,8 @@
 
   seqdiag = pythonPackages.seqdiag;
 
+  sequeler = callPackage ../applications/misc/sequeler { };
+
   screenfetch = callPackage ../tools/misc/screenfetch { };
 
   sg3_utils = callPackage ../tools/system/sg3_utils { };
```
