From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] Remove "-L" flag not needed anymore
Date: Thu, 04 Jul 2019 22:53:44 +0000
Message-ID: <64319.patch.4e34c8058d8c@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/4e34c8058d8c3bb666e9c0e74d4f35f33cb9e3be
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index fa16e8b8e77d..4a1f996e6331 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -78,7 +78,6 @@ let
     "-I" "${stdenv.cc.cc}/include/c++/${stdenv.cc.cc.version}/$(${stdenv.cc}/bin/gcc -dumpmachine)"
     "-I" "${stdenv.cc.cc}/include/c++/${stdenv.cc.cc.version}/backward"
     "-I" "${unwrapped}/lib/clang/5.0.2/include"
-    "-L" "${unwrapped}/lib"
   ];
 
 in
