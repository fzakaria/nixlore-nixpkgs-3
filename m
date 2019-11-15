From: "thefenriswolf" <stefan.rohrbacher97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] add tensorman
Date: Fri, 15 Nov 2019 11:21:00 +0000
Message-ID: <73452.patch.85c52d55ea33@nixpkgs.nixlore.dev>
In-Reply-To: <73452@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452/commits/85c52d55ea33c62273d4c96bf40516c27f58e952
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tensorman/default.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/tools/misc/tensorman/default.nix

diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
new file mode 100644
index 000000000000..c6c47618ec6f
--- /dev/null
+++ b/pkgs/tools/misc/tensorman/default.nix
@@ -0,0 +1,26 @@
+#{ pkgconfig, stdenv, rustPlatform, rustc, cargo, docker, openssl, fetchzip }:
+
+rustPlatform.buildRustPackage rec {
+  name = "tensorman-${version}";
+  version = "0.1.0";
+
+ src = fetchzip{
+    url = "https://github.com/pop-os/tensorman/archive/master_eoan.zip";
+    sha256 = "10srpa3m6bdx0hx9w0p4n699j3c6hw8xx7l2p6r0g2d2d8nakwyf";
+  };
+
+ #  src = fetchFromGitHub { # revert this to fetch from Github when upstream has github releases
+ #   owner = "pop-os";
+ #   repo = "tensorman";
+ #   rev = version;
+ 
+cargoSha256 = "1gh5w6zzrvjk60bqaf355fagijy723rvmqjh4laksd96pmzdfwn9";
+
+  meta = with stdenv.lib; {
+    description = "Utility for easy management of Tensorflow containers";
+    homepage = https://github.com/pop-os/tensorman/;
+    license = stdenv.lib.licenses.gpl3;
+    platforms =  [ "x86_64-linux" ];
+    maintainers = [  ];
+  };
+}
