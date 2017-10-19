From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Remove unnecessary specification of propagatedBuildInputs.
Date: Thu, 19 Oct 2017 07:32:38 +0000
Message-ID: <30571.patch.c6a0b01e3f65@nixpkgs.nixlore.dev>
In-Reply-To: <30571@nixpkgs.nixlore.dev>
References: <30571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30571/commits/c6a0b01e3f659e003e89b2e68b2adbdfebd84191
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/modex/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/modex/default.nix b/pkgs/development/tools/analysis/modex/default.nix
index d0ce9190981a..5b1ea1b50ce6 100644
--- a/pkgs/development/tools/analysis/modex/default.nix
+++ b/pkgs/development/tools/analysis/modex/default.nix
@@ -29,8 +29,6 @@ stdenv.mkDerivation rec {
     install -m644 ../Manual/* $out/share/modex/Manual/
     '';
   
-  propagatedBuildInputs = [ ];
-
   buildInputs = [ bison flex ];
 
   meta = {
