From: "Radvendii" <taeer@necsi.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added tldr package
Date: Sun, 03 Jan 2016 21:29:18 +0000
Message-ID: <12117.patch.ba923856180d@nixpkgs.nixlore.dev>
In-Reply-To: <12117@nixpkgs.nixlore.dev>
References: <12117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12117/commits/ba923856180d97191f83f243e0f53036626e4faa
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tldr/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 pkgs/tools/misc/tldr/default.nix

diff --git a/pkgs/tools/misc/tldr/default.nix b/pkgs/tools/misc/tldr/default.nix
new file mode 100644
index 000000000000..68d87a2c8943
--- /dev/null
+++ b/pkgs/tools/misc/tldr/default.nix
@@ -0,0 +1,17 @@
+{stdenv, clang, fetchurl, curl}:
+
+stdenv.mkDerivation {
+  name = "tldr-1.0";
+  buildInputs = [curl clang];
+  preBuild = ''
+  cd src;
+  '';
+  installPhase = ''
+  install -d $prefix/bin;
+  install tldr $prefix/bin;
+  '';
+  src = fetchurl {
+    url = "https://github.com/tldr-pages/tldr-cpp-client/archive/v1.0.tar.gz";
+    sha256 = "11k2pc4vfhx9q3cfd1145sdwhis9g0zhw4qnrv7s7mqnslzrrkgw";
+  };
+}
