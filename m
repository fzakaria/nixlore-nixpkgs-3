From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pyscf: fix build with libxc-7.2.1
Date: Wed, 16 Dec 2026 19:43:54 +0000
Message-ID: <603378.patch.23ccd3a3ed73@nixpkgs.nixlore.dev>
In-Reply-To: <603378@nixpkgs.nixlore.dev>
References: <603378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603378/commits/23ccd3a3ed73e56b255beaf6de4886de7d769268
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216194354.5_3G6qOJpQjKNuCP_Eyw_tXfQsYqyCV0N-_lCsBOK2E@z>

---
 pkgs/development/python-modules/pyscf/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 8f9a91bf7f67..671a00fd2fec 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -121,6 +121,9 @@ buildPythonPackage (finalAttrs: {
     "test_sparse_dot"
     "test_tdhf_singlet"
     "test_veff"
+    # Numerically off with libxc 7.2 (upstream tests against libxc 7.1.2)
+    "test_collinear_dks_gga_veff"
+    "test_collinear_x2c_uks_gga_fock"
 
     # Flaky when using pytest-xdist:
     #   NotImplementedError: Guess type not implemented
