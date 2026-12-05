From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/72] rPackages.fereg: fix build
Date: Sat, 05 Dec 2026 20:28:48 +0000
Message-ID: <598093.patch.137b02f6f90d@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/137b02f6f90d053f9a8776f5378cd86b4b638b30
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202848.4gBkC-08iiuc_e_J0lBuSsaoqCGj3XJS0G9nkAvzAOQ@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4604fe0d96cc..36a273541024 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -748,6 +748,10 @@ let
       cargo
       rustc
     ];
+    fereg = with pkgs; [
+      cargo
+      rustc
+    ];
     fftw = [ pkgs.pkg-config ];
     fftwtools = [ pkgs.pkg-config ];
     fieldopt = with pkgs; [
