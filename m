From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/68] rPackages.yamaa: fix build
Date: Sat, 05 Dec 2026 20:28:51 +0000
Message-ID: <598093.patch.2a5979ddb2cd@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/2a5979ddb2cde299acd33406bd1f5a061d64b685
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202851.DqhQggc3mg8BUfDlqIrQytNMCtnUR5OVJEodBljvBl4@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 11011f08ba91..f32d322ce4a1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1190,6 +1190,10 @@ let
     xml2 = [ pkgs.pkg-config ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.perl ];
     xmlrectr = [ pkgs.pkg-config ];
     xslt = [ pkgs.pkg-config ];
+    yamaa = with pkgs; [
+      cargo
+      rustc
+    ];
     yaml12 = with pkgs; [
       cargo
       rustc
