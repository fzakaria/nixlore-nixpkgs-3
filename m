From: "Badi' Abdul-Wahid" <io@badi.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Skip `test_unc_paths` on darwin
Date: Mon, 11 May 2020 21:56:34 +0000
Message-ID: <87628.patch.f642b1f7acda@nixpkgs.nixlore.dev>
In-Reply-To: <87628@nixpkgs.nixlore.dev>
References: <87628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87628/commits/f642b1f7acda6a356e15c343851b2b5eb9f14af8
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipykernel/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ipykernel/default.nix b/pkgs/development/python-modules/ipykernel/default.nix
index faf8d4b31b02..35bdcaa8a405 100644
--- a/pkgs/development/python-modules/ipykernel/default.nix
+++ b/pkgs/development/python-modules/ipykernel/default.nix
@@ -42,6 +42,9 @@ buildPythonPackage rec {
     "test_subprocess_print"
     "test_subprocess_error"
     "test_ipython_start_kernel_no_userns"
+    
+    # see https://github.com/NixOS/nixpkgs/issues/87626
+    "test_unc_paths"    
   ] ++ lib.optionals (pythonOlder "3.8") [
     # flaky test https://github.com/ipython/ipykernel/issues/485
     "test_shutdown"
