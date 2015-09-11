From: "Paulus Esterhazy" <pesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel: no dependency on `procps` on Darwin
Date: Fri, 11 Sep 2015 09:16:21 +0000
Message-ID: <9789.patch.caf43ad5af9d@nixpkgs.nixlore.dev>
In-Reply-To: <9789@nixpkgs.nixlore.dev>
References: <9789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9789/commits/caf43ad5af9dc9936f38b2cc4d22c0d224dc5e5d
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #9592
---
 pkgs/tools/misc/parallel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
index d96ca1080d83..1d3d14d7e234 100644
--- a/pkgs/tools/misc/parallel/default.nix
+++ b/pkgs/tools/misc/parallel/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     sed -i 's,#![ ]*/usr/bin/env[ ]*perl,#!${perl}/bin/perl,' $out/bin/*
 
     wrapProgram $out/bin/parallel \
-      --prefix PATH : "${procps}/bin" \
+      ${if stdenv.isLinux then ("--prefix PATH \":\" ${procps}/bin") else ""} \
       --prefix PATH : "${perl}/bin" \
   '';
 
