From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cb0cat: version 20131216153906
Date: Thu, 27 Feb 2014 18:21:32 +0000
Message-ID: <1848.patch.2059d4c33959@nixpkgs.nixlore.dev>
In-Reply-To: <1848@nixpkgs.nixlore.dev>
References: <1848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1848/commits/2059d4c3395922b2f969a12a5d55e31812f75467
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/tools/security/cb0cat/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/security/cb0cat/default.nix

diff --git a/pkgs/tools/security/cb0cat/default.nix b/pkgs/tools/security/cb0cat/default.nix
new file mode 100644
index 000000000000..e35434f3cc26
--- /dev/null
+++ b/pkgs/tools/security/cb0cat/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name    = "cb0cat-${version}";
+  version = "20131216153906";
+
+  src = fetchurl {
+    url    = "https://www.cblnk.com/cb0cat/dist/${name}.tgz";
+    sha256 = "182767nxfyiis7ac8bn5v8rxb9vlly8n5w42pz1dd0751xwdlp82";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv cb0cat $out/bin
+  '';
+
+  meta = {
+    description = "cryptographic tool based on the CBEAMr0 sponge function";
+    homepage    = "https://www.cblnk.com";
+    license     = stdenv.lib.licenses.bsd3;
+    maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44a23e828dfd..e7b9a078a8ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -424,6 +424,8 @@ let
 
   aescrypt = callPackage ../tools/misc/aescrypt { };
 
+  cb0cat = callPackage ../tools/security/cb0cat { };
+
   ahcpd = callPackage ../tools/networking/ahcpd { };
 
   aircrackng = callPackage ../tools/networking/aircrack-ng { };
