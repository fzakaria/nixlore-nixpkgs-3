From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allure: init at 2.7.0
Date: Wed, 26 Sep 2018 00:42:32 +0000
Message-ID: <47376.patch.b1c11ef11d90@nixpkgs.nixlore.dev>
In-Reply-To: <47376@nixpkgs.nixlore.dev>
References: <47376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47376/commits/b1c11ef11d9036330cf5ae8f35cf011a59840bcf
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/allure/default.nix | 42 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/tools/allure/default.nix

diff --git a/pkgs/development/tools/allure/default.nix b/pkgs/development/tools/allure/default.nix
new file mode 100644
index 000000000000..8054c525c73a
--- /dev/null
+++ b/pkgs/development/tools/allure/default.nix
@@ -0,0 +1,42 @@
+
+#url = https://dl.bintray.com/qameta/generic/io/qameta/allure/allure/2.7.0/allure-2.7.0.tgz;
+{ lib, stdenv, makeWrapper, fetchurl, jre }:
+
+stdenv.mkDerivation rec {
+  version = "2.7.0";
+  pname = "allure";
+  name = "${pname}-${version}";
+  share-app-dir = name;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ jre ];
+
+  src = fetchurl {
+    url = "https://dl.bintray.com/qameta/generic/io/qameta/allure/${pname}/${version}/${pname}-${version}.tgz";
+    sha256 = "181996wayplpmss5x4kiilpr4wg1mnbzbv88kr8kv3j22gwygx0g";
+  };
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    mkdir -p "$out/share"
+    cd "$out/share"
+    tar xvzf $src
+
+    mkdir -p "$out/bin"
+    makeWrapper $out/share/${share-app-dir}/bin/allure $out/bin/${pname} \
+      --prefix PATH : "${jre}/bin"
+  '';
+
+  meta = with lib; {
+    homepage = "https://docs.qameta.io/allure/";
+    description = ''
+        A flexible lightweight multi-language test report tool
+        with the possibility to add steps, attachments, parameters and so on.
+      '';
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jraygauthier ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6478ccb7741d..85a84bf348d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7913,6 +7913,8 @@ with pkgs;
 
   alloy = callPackage ../development/tools/alloy { };
 
+  allure = callPackage ../development/tools/allure { };
+
   adtool = callPackage ../tools/admin/adtool { };
 
   augeas = callPackage ../tools/system/augeas { };
