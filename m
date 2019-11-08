From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crypto-commons: init at unstable-2019-11-08
Date: Fri, 08 Nov 2019 18:49:26 +0000
Message-ID: <73069.patch.ab98be76b7a1@nixpkgs.nixlore.dev>
In-Reply-To: <73069@nixpkgs.nixlore.dev>
References: <73069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73069/commits/ab98be76b7a1f6c608e4455d30ea8695bbd5a95b
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crypto-commons/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/crypto-commons/default.nix

diff --git a/pkgs/development/python-modules/crypto-commons/default.nix b/pkgs/development/python-modules/crypto-commons/default.nix
new file mode 100644
index 000000000000..3b8d5d77bdc9
--- /dev/null
+++ b/pkgs/development/python-modules/crypto-commons/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, gmpy2
+, isPy3k
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "crypto-commons";
+  version = "unstable-2019-11-08";
+
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "p4-team";
+    repo = pname;
+    rev = "8f54fae30c71fddbc75a6eab3b8bca1fee56fb69";
+    sha256 = "1f5xwcqwc55b4ap2z173h38x5dny126iikp7rji0sfap6jm6gvxk";
+  };
+
+  checkInputs = [ gmpy2 ];
+
+  meta = with lib; {
+    description = "A small python module for common CTF crypto functions";
+    homepage = "https://github.com/p4-team/crypto-commons";
+    maintainers = [ maintainers.pamplemousse ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9df5646d8eb..cdbc39197b57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -497,6 +497,8 @@ in {
 
   codespell = callPackage ../development/python-modules/codespell { };
 
+  crypto-commons = callPackage ../development/python-modules/crypto-commons { };
+
   curio = callPackage ../development/python-modules/curio { };
 
   dendropy = callPackage ../development/python-modules/dendropy { };
