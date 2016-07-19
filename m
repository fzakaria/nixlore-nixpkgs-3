From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-bitstring: git -> 2.0.4
Date: Tue, 19 Jul 2016 08:27:26 +0000
Message-ID: <17002.c233564535@nixpkgs.nixlore.dev>
In-Reply-To: <17002@nixpkgs.nixlore.dev>
References: <17002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17002#issuecomment-233564535
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. If we want to keep this package, the latest state of the git repository can be found at: https://storage.googleapis.com/google-code-archive-source/v2/code.google.com/bitstring/source-archive.zip For how long? I don’t know. If you find it useful, here is a tested patch.

```
diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
index 2dc1b51..26b41a7 100644
--- a/pkgs/development/ocaml-modules/bitstring/default.nix
+++ b/pkgs/development/ocaml-modules/bitstring/default.nix
@@ -1,12 +1,11 @@
-{stdenv, fetchgit, buildOcaml, time, autoconf, automake}:
+{ stdenv, fetchzip, buildOcaml, time, autoconf, automake }:

 buildOcaml rec {
   name = "bitstring";
   version = "f1673f8"; 
-  src = fetchgit {
-    url = "https://code.google.com/p/bitstring/";
-    rev = "f1673f8";
-    sha256 = "1lh97qf1b7mq64pxkphr2w91ri5hfwg58cpjb2xd8a453c9jylw4";
+  src = fetchzip {
+    url = https://storage.googleapis.com/google-code-archive-source/v2/code.google.com/bitstring/source-archive.zip;
+    sha256 = "03343yggwp3y483zj5axaalxlnl698xrjiv3hmd4c2s05g53iwas";
   };

   patches = [ ./camlp4-git.patch ./meta.patch ./srcdir.patch ];
```
