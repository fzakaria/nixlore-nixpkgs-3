From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purple-instagram: init at git-2019-01-13
Date: Thu, 04 Jul 2019 22:16:33 +0000
Message-ID: <64317.patch.67d6f0ec7692@nixpkgs.nixlore.dev>
In-Reply-To: <64317@nixpkgs.nixlore.dev>
References: <64317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64317/commits/67d6f0ec769254ce250bb34de9dd561dcf15adfb
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Casarin <jb55@jb55.com>
---
 .../purple-instagram/default.nix              | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-instagram/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-instagram/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-instagram/default.nix
new file mode 100644
index 000000000000..e78dc2ab2da3
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-instagram/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, pidgin, glib, json-glib }:
+
+stdenv.mkDerivation rec {
+  name = "purple-instagram-${version}";
+  version = "2019-01-13";
+
+  src = fetchFromGitHub {
+    owner = "EionRobb";
+    repo = "purple-instagram";
+    rev = "6add7c2aeadd3b0eb77d9554a5fce6c0d0612e6a";
+    sha256 = "1669zgdv9ccbqh7img4v600xsj5c1f772hidd4mcr7n57xcrkdwj";
+  };
+
+  buildInputs = [ pidgin glib json-glib ];
+
+  PKG_CONFIG_PURPLE_PLUGINDIR = "${placeholder "out"}/lib/purple-2";
+  PKG_CONFIG_PURPLE_DATADIR = "${placeholder "out"}/share";
+
+  meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
+    description = "Instagram chat support for pidgin";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jb55 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99630d59aae7..c965456a3a58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19654,6 +19654,8 @@ in
 
   purple-hangouts = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-hangouts { };
 
+  purple-instagram = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-instagram { };
+
   purple-lurch = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-lurch { };
 
   purple-matrix = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-matrix { };
