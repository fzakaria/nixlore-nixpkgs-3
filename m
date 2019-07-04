From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] More robust path in flag
Date: Thu, 04 Jul 2019 22:53:37 +0000
Message-ID: <64319.patch.7e553d59f0f2@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/7e553d59f0f2cd7d8ef1353d36ab5a68cb24a195
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/interpreters/cling/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index e4a65a1507f5..b7fcdfc06428 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -76,7 +76,7 @@ let
     "-I" "${gcc-unwrapped}/include/c++/9.3.0"
     "-I" "${unwrapped}/include"
     "-I" "${glibc.dev}/include"
-    "-I" "${gcc-unwrapped}/include/c++/9.3.0/x86_64-unknown-linux-gnu"
+    "-I" "${gcc-unwrapped}/include/c++/${gcc-unwrapped.version}/$(${gcc-unwrapped}/bin/gcc -dumpmachine)"
     "-I" "${unwrapped}/lib/clang/5.0.2/include"
     "-L" "${unwrapped}/lib"
   ];
