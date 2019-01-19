From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] energyplus: init at 9.0.1
Date: Sat, 19 Jan 2019 09:32:18 +0000
Message-ID: <54307.patch.3e7aefae4a2f@nixpkgs.nixlore.dev>
In-Reply-To: <54307@nixpkgs.nixlore.dev>
References: <54307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54307/commits/3e7aefae4a2ff0ce383ab4940b0989d2e4f4caf1
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/energyplus/default.nix       | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/science/misc/energyplus/default.nix

diff --git a/pkgs/applications/science/misc/energyplus/default.nix b/pkgs/applications/science/misc/energyplus/default.nix
new file mode 100644
index 000000000000..90cf9cc13a63
--- /dev/null
+++ b/pkgs/applications/science/misc/energyplus/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, cmake, python }:
+
+stdenv.mkDerivation rec {
+
+  name = "energyplus";
+  version = "9.0.1";
+
+  src = fetchFromGitHub {
+    owner = "NREL";
+    repo = "EnergyPlus";
+    rev = "v${version}";
+    sha256 = "1578iv879dsyjssq0slfmyk1a3dpsg8xswrskwin7n6l0iasy1hc";
+  };
+
+  buildInputs = [ cmake python ];
+
+  # cmakeFlags = [
+  #   "-DBUILD_FORTRAN=ON"
+  # ];
+
+  meta = with stdenv.lib; {
+    description = "A whole building energy simulation program";
+    homepage = https://energyplus.net/;
+    maintainers = with maintainers; [ jluttine ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d00a87c336d..56a7f7624889 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2516,6 +2516,8 @@ in
     tinyxml2 = tinyxml-2;
   };
 
+  energyplus = callPackage ../applications/science/misc/energyplus { };
+
   enscript = callPackage ../tools/text/enscript { };
 
   entr = callPackage ../tools/misc/entr { };
