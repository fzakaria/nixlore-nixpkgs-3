From: "Max Gonzih" <gonzih@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doge: Init at 3.5.0
Date: Tue, 07 May 2019 00:19:08 +0000
Message-ID: <61065.patch.d557938feebb@nixpkgs.nixlore.dev>
In-Reply-To: <61065@nixpkgs.nixlore.dev>
References: <61065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61065/commits/d557938feebb8cb8e52eab2a2080cff10b24eb2f
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/doge/default.nix      | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/misc/doge/default.nix

diff --git a/pkgs/misc/doge/default.nix b/pkgs/misc/doge/default.nix
new file mode 100644
index 000000000000..37acfbf4a8ab
--- /dev/null
+++ b/pkgs/misc/doge/default.nix
@@ -0,0 +1,18 @@
+{ stdenv , python3Packages }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "doge";
+  version = "3.5.0";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "0lwdl06lbpnaqqjk8ap9dsags3bzma30z17v0zc7spng1gz8m6xj";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/thiderman/doge;
+    description = "wow very terminal doge";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Gonzih ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 451219c3c35c..3f0b732fc95d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15940,6 +15940,8 @@ in
 
   documize-community = callPackage ../servers/documize-community { };
 
+  doge = callPackage ../misc/doge { };
+
   doulos-sil = callPackage ../data/fonts/doulos-sil { };
 
   cabin = callPackage ../data/fonts/cabin { };
