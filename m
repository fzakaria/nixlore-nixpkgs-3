From: "ranguli" <hello@joshmurphy.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trenchbroom: init at 2019.6
Date: Sat, 28 Dec 2019 14:53:15 +0000
Message-ID: <76607.patch.9a129f47430a@nixpkgs.nixlore.dev>
In-Reply-To: <76607@nixpkgs.nixlore.dev>
References: <76607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76607/commits/9a129f47430a0f88fe4227f38611102a0f40ff4c
X-GitHub-Login: ranguli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/trenchbroom/default.nix | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/trenchbroom/default.nix

diff --git a/pkgs/applications/misc/trenchbroom/default.nix b/pkgs/applications/misc/trenchbroom/default.nix
new file mode 100644
index 000000000000..e7327b2bf5fe
--- /dev/null
+++ b/pkgs/applications/misc/trenchbroom/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchgit, lib, git, wxGTK31, cmake, mesa, mesa_glu, freeimage, freetype, pandoc, libX11 }:
+
+stdenv.mkDerivation rec {
+  pname = "TrenchBroom";
+  version = "2019.6";
+
+  src = fetchgit {
+    url = "https://github.com/kduske/TrenchBroom.git";
+    deepClone = true;
+    rev = "v${version}";
+    sha256 = "1yx09jcz7psg4l9m89amhda30lrclzk74rfp8avbhkz9bypkqn95";
+  };
+
+  buildInputs = [ mesa mesa_glu freeimage freetype pandoc wxGTK31 libX11 ];
+  nativeBuildInputs = [ cmake git ];
+  cmakeFlags = [ "-DwxWidgets_PREFIX=${wxGTK31}" ];
+  hardeningDisable = [ "format" ];
+
+  postInstall = "mkdir $out/share/applications; ln -s ../TrenchBroom/trenchbroom.desktop $out/share/applications";
+
+  meta = with stdenv.lib; {
+    description = "TrenchBroom is a modern cross-platform level editor for Quake-engine based games";
+    homepage = http://kristianduske.com/trenchbroom;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ranguli ];
+    platforms = platforms.all;
+  };
+}
