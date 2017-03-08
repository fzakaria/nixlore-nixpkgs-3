From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skim: init at 1.4.27
Date: Wed, 08 Mar 2017 10:32:41 +0000
Message-ID: <23630.patch.52d030a7d5a6@nixpkgs.nixlore.dev>
In-Reply-To: <23630@nixpkgs.nixlore.dev>
References: <23630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23630/commits/52d030a7d5a6c8b409ca0ddd2042ce22c27ea397
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/skim/default.nix | 32 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/misc/skim/default.nix

diff --git a/pkgs/applications/misc/skim/default.nix b/pkgs/applications/misc/skim/default.nix
new file mode 100644
index 000000000000..6341dd119063
--- /dev/null
+++ b/pkgs/applications/misc/skim/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchurl, undmg }:
+
+stdenv.mkDerivation rec {
+  name = "skim-${version}";
+  version = "1.4.27";
+
+  src = fetchurl {
+    url = "https://downloads.sourceforge.net/skim-app/Skim/Skim-${version}/Skim-${version}.dmg";
+    sha256 = "173q24mvir14lqk6w2ixw66a5vj2ljcc4szaqdxfwna005vhbkm3";
+  };
+
+  buildInputs = [ undmg ];
+
+  installPhase = ''
+    local app=$out/Applications/Skim.app
+
+    mkdir -p $app
+    cp -R . $app
+    chmod a+x $app/Contents/MacOS/Skim
+  '';
+
+  meta = with stdenv.lib; {
+    description = "PDF reader and note-taker for OS X";
+    homepage = "http://skim-app.sourceforge.net";
+    repositories.svn = "https://svn.code.sf.net/p/skim-app/code/trunk";
+
+    license = licenses.bsd2;
+
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ yurrriq ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2df2e30fc5e..c209f4dfe9c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15821,6 +15821,8 @@ with pkgs;
     ];
   };
 
+  skim = callPackage ../applications/misc/skim { };
+
   skrooge = libsForQt5.callPackage ../applications/office/skrooge {};
 
   slim = callPackage ../applications/display-managers/slim {
