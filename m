From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.cooldict: init at unstable-2019-10-29
Date: Tue, 10 Sep 2019 15:49:12 +0000
Message-ID: <68428.patch.e4b89d6a4166@nixpkgs.nixlore.dev>
In-Reply-To: <68428@nixpkgs.nixlore.dev>
References: <68428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68428/commits/e4b89d6a41669bb8aa61df97315bc5e3b70f65a7
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cooldict/default.nix       | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/cooldict/default.nix

diff --git a/pkgs/development/python-modules/cooldict/default.nix b/pkgs/development/python-modules/cooldict/default.nix
new file mode 100644
index 000000000000..5df695c835df
--- /dev/null
+++ b/pkgs/development/python-modules/cooldict/default.nix
@@ -0,0 +1,29 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "cooldict";
+  version = "unstable-2019-10-29";
+
+  src = fetchFromGitHub {
+    owner = "zardus";
+    repo = pname;
+    rev = "32d56888b555f4513a0e41193bfa49e0e5497a7b";
+    sha256 = "1nwf2gd6mx9nm0s9bg0xd5a7b286ph0789fnadri5yd8qqfwr50i";
+  };
+
+  # No tests in repo.
+  doCheck = false;
+
+  # Verify imports still work.
+  pythonImportsCheck = [ "cooldict" ];
+
+  meta = with lib; {
+    description = "Some useful dict-like structures";
+    homepage = "https://github.com/zardus/cooldict";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.pamplemousse ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7183f7a7934..ebba6d117bcb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -483,6 +483,8 @@ in {
 
   connexion = callPackage ../development/python-modules/connexion { };
 
+  cooldict = callPackage ../development/python-modules/cooldict { };
+
   cozy = callPackage ../development/python-modules/cozy { };
 
   codespell = callPackage ../development/python-modules/codespell { };
