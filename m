From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] btest: init at 0.59
Date: Fri, 27 Dec 2019 22:01:02 +0000
Message-ID: <76589.patch.e1ded22a8cc4@nixpkgs.nixlore.dev>
In-Reply-To: <76589@nixpkgs.nixlore.dev>
References: <76589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76589/commits/e1ded22a8cc4ef670419bc041f428a4ca4a07477
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/zeek/btest
---
 pkgs/development/tools/btest/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/tools/btest/default.nix

diff --git a/pkgs/development/tools/btest/default.nix b/pkgs/development/tools/btest/default.nix
new file mode 100644
index 000000000000..5db54bc4fa45
--- /dev/null
+++ b/pkgs/development/tools/btest/default.nix
@@ -0,0 +1,22 @@
+{ lib, python3Packages }:
+
+with python3Packages;
+buildPythonApplication rec {
+  pname = "btest";
+  version = "0.59";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ic2c1gvp448d5h0b9vsk6813hfffznb26b5si7jk1dhqb27hva4";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A Simple Driver for Basic Unit Tests";
+    homepage = "https://github.com/zeek/btest";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.tobim ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd59fa7bbd24..3f765490aebc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9686,6 +9686,8 @@ in
     wxGTK = wxGTK30;
   };
 
+  btest = callPackage ../development/tools/btest { };
+
   buck = callPackage ../development/tools/build-managers/buck { };
 
   buildkite-agent = buildkite-agent2;
