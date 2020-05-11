From: "Sebastian Ullrich" <sebasti@nullri.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyp: init at 0.2.1
Date: Mon, 11 May 2020 15:21:44 +0000
Message-ID: <87605.patch.47e5700500e8@nixpkgs.nixlore.dev>
In-Reply-To: <87605@nixpkgs.nixlore.dev>
References: <87605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87605/commits/47e5700500e864d000799e21047a99e7afc8d03b
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 +++++
 pkgs/development/tools/pyp/default.nix | 32 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/tools/pyp/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a28165c3e298..db95e0d2efcf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6691,6 +6691,12 @@
     githubId = 55767703;
     name = "Iván Brito";
   };
+  Kha = {
+    email = "sebasti@nullri.ch";
+    github = "Kha";
+    githubId = 109126;
+    name = "Sebastian Ullrich";
+  };
   khumba = {
     email = "bog@khumba.net";
     github = "khumba";
diff --git a/pkgs/development/tools/pyp/default.nix b/pkgs/development/tools/pyp/default.nix
new file mode 100644
index 000000000000..e7e29b80b4b8
--- /dev/null
+++ b/pkgs/development/tools/pyp/default.nix
@@ -0,0 +1,32 @@
+{ lib, fetchFromGitHub, python3Packages,
+  # test dependencies
+  bc, jq
+}:
+
+with python3Packages;
+
+buildPythonApplication rec {
+  pname = "pyp";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "hauntsaninja";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "1p2mqkgqh138vkry0rc4d65ksffypsqlbza1dzc9h2prrx8dbysw";
+  };
+
+  buildInputs = [ astunparse ];
+  checkInputs = [ pytest bc jq ];
+  checkPhase = ''
+    PATH=$out/bin:$PATH pytest
+  '';
+
+  meta = with lib; {
+    description = "Easily run Python at the shell";
+    homepage = "https://github.com/hauntsaninja/pyp";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = [ maintainers.Kha ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51b8eb6f2688..5f8e7dc1d2e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -443,6 +443,8 @@ with pkgs;
 
   ptouch-print = callPackage ../misc/ptouch-print { };
 
+  pyp = callPackage ../development/tools/pyp { };
+
   demoit = callPackage ../servers/demoit { };
 
   deviceTree = callPackage ../os-specific/linux/device-tree {};
