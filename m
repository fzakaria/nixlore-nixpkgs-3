From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add tkabber plugins v0.11.1.
Date: Mon, 04 Jun 2012 19:50:48 +0000
Message-ID: <3.patch.35682470711a@nixpkgs.nixlore.dev>
In-Reply-To: <3@nixpkgs.nixlore.dev>
References: <3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3/commits/35682470711a81cd4ff5117f625c8d8c6d33443a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tkabber-plugins/default.nix                | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix                |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/tkabber-plugins/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/tkabber-plugins/default.nix b/pkgs/applications/networking/instant-messengers/tkabber-plugins/default.nix
new file mode 100644
index 000000000000..c361f3270e65
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/tkabber-plugins/default.nix
@@ -0,0 +1,18 @@
+{stdenv, fetchurl, tkabber}:
+
+stdenv.mkDerivation rec {
+  name = "tkabber-plugins-${version}";
+  version = "0.11.1";
+
+  src = fetchurl {
+    url = "http://files.jabber.ru/tkabber/tkabber-plugins-${version}.tar.gz";
+    sha256 = "0jxriqvsckbih5a4lpisxy6wjw022wsz5j5n171gz0q3xw19dbgz";
+  };
+
+  configurePhase = ''
+    mkdir -p $out/bin
+    sed -e "s@/usr/local@$out@" -i Makefile
+  '';
+
+  buildInputs = [tkabber];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3e791a5665c..0e3152f1d2cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1559,6 +1559,8 @@ let
 
   tkabber = callPackage ../applications/networking/instant-messengers/tkabber { };
 
+  tkabber_plugins = callPackage ../applications/networking/instant-messengers/tkabber-plugins { };
+
   tm = callPackage ../tools/system/tm { };
 
   trang = callPackage ../tools/text/xml/trang { };
