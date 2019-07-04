From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] Add another include path that cling autodetects
Date: Thu, 04 Jul 2019 22:53:43 +0000
Message-ID: <64319.patch.408b309de18e@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/408b309de18e1f84e9c8ac72574f6c29a94da2e4
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index e5c01464758b..fa16e8b8e77d 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -76,6 +76,7 @@ let
     "-I" "${unwrapped}/include"
     "-I" "${glibc.dev}/include"
     "-I" "${stdenv.cc.cc}/include/c++/${stdenv.cc.cc.version}/$(${stdenv.cc}/bin/gcc -dumpmachine)"
+    "-I" "${stdenv.cc.cc}/include/c++/${stdenv.cc.cc.version}/backward"
     "-I" "${unwrapped}/lib/clang/5.0.2/include"
     "-L" "${unwrapped}/lib"
   ];
