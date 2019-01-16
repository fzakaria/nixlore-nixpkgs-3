From: "Ariel" <ingenieroariel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Tegola v0.8.1
Date: Wed, 16 Jan 2019 19:14:22 +0000
Message-ID: <54087.patch.88ecba7d1a31@nixpkgs.nixlore.dev>
In-Reply-To: <54087@nixpkgs.nixlore.dev>
References: <54087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54087/commits/88ecba7d1a31de54da3f2d56f250c1bccaa0c47e
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tegola/default.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/servers/tegola/default.nix

diff --git a/pkgs/servers/tegola/default.nix b/pkgs/servers/tegola/default.nix
new file mode 100644
index 000000000000..704e2b7f053a
--- /dev/null
+++ b/pkgs/servers/tegola/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildGoPackage, fetchgit }:
+
+buildGoPackage rec {
+  name = "tegola-${version}";
+  version = "0.8.1";
+  rev = "8b2675a63624ad1d69a8d2c84a6a3f3933e25ca1";
+
+  goPackagePath = "github.com/go-spatial/tegola";
+
+  src = fetchgit {
+    inherit rev;
+    url = "https://github.com/go-spatial/tegola";
+    sha256 = "1f70vsrj3i1d0kg76a8s741nps71hrglgyyrz2xm6a8b31w833pi";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = https://www.tegola.io/;
+    description = "Mapbox Vector Tile server";
+    maintainers = with maintainers; [ ingenieroariel ];
+    platforms = platforms.unix;
+    license = licenses.mit;
+  };
+
+}
+
+
