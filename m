From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recoverjpeg: init at 2.6.1
Date: Wed, 13 Dec 2017 22:57:09 +0000
Message-ID: <32650.patch.cc8254ae9be1@nixpkgs.nixlore.dev>
In-Reply-To: <32650@nixpkgs.nixlore.dev>
References: <32650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32650/commits/cc8254ae9be167ae32dc6da8970a8b1124ef58f9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/recoverjpeg/default.nix | 28 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/recoverjpeg/default.nix

diff --git a/pkgs/tools/misc/recoverjpeg/default.nix b/pkgs/tools/misc/recoverjpeg/default.nix
new file mode 100644
index 000000000000..e0fefe85b9fd
--- /dev/null
+++ b/pkgs/tools/misc/recoverjpeg/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, makeWrapper, python2, exif, imagemagick }:
+
+stdenv.mkDerivation rec {
+  name = "recoverjpeg-${version}";
+  version = "2.6.1";
+
+  src = fetchurl {
+    url = "https://www.rfc1149.net/download/recoverjpeg/${name}.tar.gz";
+    sha256 = "00zi23l4nq9nfjg1zzbpsfxf1s47r5w713aws90w13fd19jqn0rj";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ python2 ];
+
+  postFixup = ''
+    wrapProgram $out/bin/sort-pictures \
+      --prefix PATH : ${stdenv.lib.makeBinPath [ exif imagemagick ]}
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://rfc1149.net/devel/recoverjpeg.html;
+    description = "Recover lost JPEGs and MOV files on a bogus memory card or disk";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ dotlambda ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57c15125d2a3..cdc8a6ed2811 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4274,6 +4274,8 @@ with pkgs;
 
   reckon = callPackage ../tools/text/reckon { };
 
+  recoverjpeg = callPackage ../tools/misc/recoverjpeg { };
+
   reposurgeon = callPackage ../applications/version-management/reposurgeon { };
 
   reptyr = callPackage ../os-specific/linux/reptyr {};
