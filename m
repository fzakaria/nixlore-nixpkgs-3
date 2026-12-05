From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/68] rPackages.connectivity: fix build
Date: Sat, 05 Dec 2026 20:28:43 +0000
Message-ID: <598093.patch.1e1344c39b2c@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/1e1344c39b2c2a854ffdf630e7b49a05ec2c1542
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202843.C-Fhb2EWgfx6EalmhqLkBrFAfp7k5z6cfsk6qcMa_E8@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1bd752456de5..3d48c1ce5658 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -685,6 +685,10 @@ let
     clustermq = [ pkgs.pkg-config ];
     coga = [ pkgs.gsl ]; # for gsl-config
     coinclp = [ pkgs.pkg-config ];
+    connectivity = with pkgs; [
+      cargo
+      rustc
+    ];
     cpp11bigwig = [ pkgs.curl ]; # for curl-config
     crc32c = [
       pkgs.which
