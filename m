From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/72] rPackages.cvxoptdes: fix build
Date: Sat, 05 Dec 2026 20:28:37 +0000
Message-ID: <598093.patch.857bd6c33219@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/857bd6c3321924e100eaff4889b0b4f0efdeb6e5
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202837.WEwC_h8dLNJp-koE0Qj9vQvOBC6_5fK0Txs6DPHLESA@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index b4450bae0c46..1845deb76ccc 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -686,6 +686,10 @@ let
       pkgs.which
       pkgs.cmake
     ];
+    cvxoptdes = with pkgs; [
+      cmake
+      which
+    ];
     data_table = [ pkgs.pkg-config ];
     datasusr = with pkgs; [
       cargo
