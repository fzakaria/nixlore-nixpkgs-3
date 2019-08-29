From: =?utf-8?q?Jos=C3=A9-Paul_Dominguez?= <jose-paul.dominguez@algolia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxychains-ng: init at 4.14
Date: Thu, 29 Aug 2019 13:32:39 +0000
Message-ID: <67688.patch.90b7cb41de85@nixpkgs.nixlore.dev>
In-Reply-To: <67688@nixpkgs.nixlore.dev>
References: <67688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67688/commits/90b7cb41de8532a7ed5b2630e45769aae14893a5
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/proxychains-ng/default.nix     | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/tools/networking/proxychains-ng/default.nix

diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
new file mode 100644
index 000000000000..08e02bd4003a
--- /dev/null
+++ b/pkgs/tools/networking/proxychains-ng/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub }:
+
+let
+  proxychains-ng-src-4-14 = fetchFromGitHub {
+    owner = "rofl0r";
+    repo = "proxychains-ng";
+    rev = "e895fb713ac1c1e92ee0795645f220573181c6fb";
+    sha256 = "03wk2xpxwc7kwlq6z9jf9df1vlh6p0dn0kf826fh1k7nfaa8c4py";
+  };
+in
+stdenv.mkDerivation rec {
+  name = "proxychains-ng-${version}";
+  version = "4.14";
+
+  src = proxychains-ng-src-4-14;
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/rofl0r/proxychains-ng;
+    changelog = "https://github.com/rofl0r/proxychains-ng/tree/v${version}";
+    license = licenses.gpl2;
+    platforms = with platforms; linux ++ freebsd ++ netbsd ++ openbsd ++ darwin;
+    description = "Proxifier";
+  };
+}
