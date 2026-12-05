From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/68] rPackages.datausr: fix build
Date: Sat, 05 Dec 2026 20:28:32 +0000
Message-ID: <598093.patch.aacfaf30a07e@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/aacfaf30a07e458e769040f25e62594c19cad9e2
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202832.-_wD3LmMKY6h81Y3xuCe6fWbGk02Owf8jgHUZWeX0ZM@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 349d969ec5ad..3c1163538ad5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -687,6 +687,10 @@ let
       pkgs.cmake
     ];
     data_table = [ pkgs.pkg-config ];
+    datasusr = with pkgs; [
+      cargo
+      rustc
+    ];
     datefixR = with pkgs; [
       cargo
       rustc
