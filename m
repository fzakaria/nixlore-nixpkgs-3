From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] pkgs/nixops: convert to python module
Date: Tue, 24 Nov 2026 19:50:32 +0000
Message-ID: <592689.patch.48b85c3ab134@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/48b85c3ab1346093948b7b90748859a821e09548
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevents an error on instantiation.
---
 pkgs/applications/networking/cluster/nixops/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 8dc8c1bb8c44..95c71625ca57 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -23,7 +23,7 @@ let
       packageOverrides =
         self: super:
         {
-          nixops = self.callPackage ./unwrapped.nix { };
+          nixops = self.toPythonModule (self.callPackage ./unwrapped.nix { });
         }
         // (this.plugins self super);
     };
