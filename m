From: "Utku Demir" <utdemir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add libstdc++.dylib to pure-darwin system deps
Date: Thu, 22 Oct 2015 23:05:18 +0000
Message-ID: <10553.patch.b6be4fd1a976@nixpkgs.nixlore.dev>
In-Reply-To: <10553@nixpkgs.nixlore.dev>
References: <10553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10553/commits/b6be4fd1a9767fc66508ca0422ae6c76c527a31e
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the node modules with npm bindings calls cc
with -lstdc++, and clang can't find the dynamic
library without this patch.
---
 pkgs/stdenv/pure-darwin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/pure-darwin/default.nix b/pkgs/stdenv/pure-darwin/default.nix
index c043da8a8a79..7509ff633274 100644
--- a/pkgs/stdenv/pure-darwin/default.nix
+++ b/pkgs/stdenv/pure-darwin/default.nix
@@ -14,6 +14,7 @@ let
     "/usr/lib/libauto.dylib"
     "/usr/lib/libc++abi.dylib"
     "/usr/lib/libc++.1.dylib"
+    "/usr/lib/libstdc++.dylib"
     "/usr/lib/libDiagnosticMessagesClient.dylib"
     "/usr/lib/system"
   ];
