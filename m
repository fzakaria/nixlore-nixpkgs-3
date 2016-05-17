From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-cmd: init at 2016-01-10
Date: Tue, 17 May 2016 17:10:18 +0000
Message-ID: <15525.patch.0873cb7b3bea@nixpkgs.nixlore.dev>
In-Reply-To: <15525@nixpkgs.nixlore.dev>
References: <15525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15525/commits/0873cb7b3bea6cafa6a0f77bade8d62ad3d5b2d7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix-cmd/default.nix    | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/tools/package-management/nix-cmd/default.nix

diff --git a/pkgs/tools/package-management/nix-cmd/default.nix b/pkgs/tools/package-management/nix-cmd/default.nix
new file mode 100644
index 000000000000..d212440b6b3b
--- /dev/null
+++ b/pkgs/tools/package-management/nix-cmd/default.nix
@@ -0,0 +1,19 @@
+{pythonPackages, fetchgit}:
+
+pythonPackages.buildPythonApplication {
+
+  name = "nix-cmd";
+  version = "2016-01-10";
+
+  src = fetchgit {
+    url = https://github.com/FRidh/nix-cmd;
+    rev = "c8be0cd8b30fd8edcbb01f3712701c6cd9352b15";
+    sha256 = "131rvqqqnnx1c8xy5v322wby43zy70bwiac0knhs3jhj5qdn1wgh";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [ click ];
+
+  meta = {
+    description = "The nix command provides a user-friendly way to use the Nix package manager";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b4fa87bd763..bcb8813c8759 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16468,6 +16468,8 @@ in
     nixStable
     nixUnstable;
 
+  nix-cmd = callPackage ../tools/package-management/nix-cmd { };
+
   nixops = callPackage ../tools/package-management/nixops { };
 
   nixopsUnstable = nixops;# callPackage ../tools/package-management/nixops/unstable.nix { };
