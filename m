From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] pythonPackages.llvmlite: keep at 0.8.0
Date: Sat, 23 Apr 2016 14:51:25 +0000
Message-ID: <14927.patch.5261229d5bd3@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927/commits/5261229d5bd3c30e10c42b608740e9ee9742f26e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aab8787bb116..232bce3bc5a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11258,6 +11258,8 @@ in modules // {
 
   llvmlite = buildPythonPackage rec {
     name = "llvmlite";
+    version = "0.8.0";
+    # In 10.0.0 the change to llvm_37 is made.
 
     disabled = isPyPy;
 
