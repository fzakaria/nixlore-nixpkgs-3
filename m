From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyscf: fix test broken with libxc-7.2.1
Date: Sun, 27 Dec 2026 11:39:00 +0000
Message-ID: <608012.patch.f220c493ce06@nixpkgs.nixlore.dev>
In-Reply-To: <608012@nixpkgs.nixlore.dev>
References: <608012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608012/commits/f220c493ce066e2825e23c3485b38301cdd10b08
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 671a00fd2fec..4a3d55107c5c 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -124,6 +124,7 @@ buildPythonPackage (finalAttrs: {
     # Numerically off with libxc 7.2 (upstream tests against libxc 7.1.2)
     "test_collinear_dks_gga_veff"
     "test_collinear_x2c_uks_gga_fock"
+    "test_m05x"
 
     # Flaky when using pytest-xdist:
     #   NotImplementedError: Guess type not implemented
