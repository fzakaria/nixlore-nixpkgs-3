From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hex2nix needs updating
Date: Tue, 13 Jun 2017 09:29:26 +0000
Message-ID: <26544.c308060288@nixpkgs.nixlore.dev>
In-Reply-To: <26544@nixpkgs.nixlore.dev>
References: <26544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26544#issuecomment-308060288
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated my hex2nix locally as follows, but it still crashes. See https://github.com/erlang-nix/hex2nix/issues/21.

```diff
diff --git a/pkgs/development/tools/erlang/hex2nix/default.nix b/pkgs/development/tools/erlang/hex2nix/default.nix
index 982bda41cd..1601be5d01 100644
--- a/pkgs/development/tools/erlang/hex2nix/default.nix
+++ b/pkgs/development/tools/erlang/hex2nix/default.nix
@@ -2,13 +2,13 @@
 
 buildRebar3 rec {
   name = "hex2nix";
-    version = "0.0.5";
+    version = "0.0.6";
 
   src = fetchFromGitHub {
     owner = "erlang-nix";
     repo = "hex2nix";
     rev = "${version}";
-      sha256 = "07bk18nib4xms8q1i4sv53drvlyllm47map4c95669lsh0j08sax";
+      sha256 = "17rkzg836v7z2xf0i5m8zqfvr23dbmw1bi3c83km92f9glwa1dbf";
   };
 
   beamDeps = [ ibrowse jsx erlware_commons getopt ];

```
