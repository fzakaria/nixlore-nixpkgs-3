From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b612: init at 2019-01-21
Date: Mon, 21 Jan 2019 17:01:04 +0000
Message-ID: <54431.patch.6234be46a2d1@nixpkgs.nixlore.dev>
In-Reply-To: <54431@nixpkgs.nixlore.dev>
References: <54431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54431/commits/6234be46a2d1d2575e5b8b5ed8f52111894366ce
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/b612/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/data/fonts/b612/default.nix

diff --git a/pkgs/data/fonts/b612/default.nix b/pkgs/data/fonts/b612/default.nix
new file mode 100644
index 000000000000..fe650857ed88
--- /dev/null
+++ b/pkgs/data/fonts/b612/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchgit }:
+stdenv.mkDerivation {
+  name = "b612-font-2019-01-21";
+
+  src = fetchgit {
+    url = "git://git.polarsys.org/gitroot/b612/b612.git";
+    rev = "bd14fde2544566e620eab106eb8d6f2b7fb1347e";
+    sha256 = "1w1w9za599w3asmdkhng9amb9w0riq6mg400p43w1qnj0zqazy3d";
+  };
+
+  buildPhase = ":";
+
+  installPhase = ''
+    mkdir -p $out/share/fonts
+    cp ./TTF/*.ttf $out/share/fonts
+  '';
+
+  meta = {
+    description = "a highly legible open source font family designed and tested to be used on aircraft cockpit screens";
+    homepage = "http://b612-font.com/";
+    platforms = stdenv.lib.platforms.all;
+    license = stdenv.lib.licenses.epl10;
+    maintainers = [ stdenv.lib.maintainers.grahamc ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25c0457c247d..a5f1c5d9c164 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15395,6 +15395,8 @@ in
 
   aurulent-sans = callPackage ../data/fonts/aurulent-sans { };
 
+  b612 = callPackage ../data/fonts/b612 { };
+
   babelstone-han = callPackage ../data/fonts/babelstone-han { };
 
   baekmuk-ttf = callPackage ../data/fonts/baekmuk-ttf { };
