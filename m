From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpcurl: add darwin as a supported platform
Date: Fri, 07 Feb 2020 10:36:40 +0000
Message-ID: <79442.patch.decc173e13c0@nixpkgs.nixlore.dev>
In-Reply-To: <79442@nixpkgs.nixlore.dev>
References: <79442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79442/commits/decc173e13c0eeca1ee2f25f92a2dfb85f81a9d8
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grpcurl works on Linux, macOS, and Windows. This adds darwin to the list
of supported platforms, so nixpkgs build it there as well.
---
 pkgs/tools/networking/grpcurl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/grpcurl/default.nix b/pkgs/tools/networking/grpcurl/default.nix
index b4c224841639..6605d4a9420c 100644
--- a/pkgs/tools/networking/grpcurl/default.nix
+++ b/pkgs/tools/networking/grpcurl/default.nix
@@ -22,6 +22,7 @@ buildGoPackage rec {
     description = "Like cURL, but for gRPC: Command-line tool for interacting with gRPC servers";
     homepage = https://github.com/fullstorydev/grpcurl;
     license = stdenv.lib.licenses.mit;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
     maintainers = with stdenv.lib.maintainers; [ knl ];
   };
 }
