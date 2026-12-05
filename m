From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/68] rPackages.rxeval: fix build
Date: Sat, 05 Dec 2026 20:28:47 +0000
Message-ID: <598093.patch.d7d6450579c7@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/d7d6450579c706febf2e941233880e05bc1ec68b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202847.ktVCyYPO74Nq0L9hjMf8SYvj0YkAC7StaYxsxlJK47Y@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1cda1fd77eed..4604fe0d96cc 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1045,6 +1045,10 @@ let
     ];
     rtracklayer = [ pkgs.pkg-config ];
     runjags = [ pkgs.pkg-config ];
+    rxeval = with pkgs; [
+      cargo
+      rustc
+    ];
     rzmq = [ pkgs.pkg-config ];
     s2 = [ pkgs.pkg-config ];
     salso = with pkgs; [
