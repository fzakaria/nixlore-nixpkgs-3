From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siege: fix build after multiple-outputs
Date: Thu, 28 Apr 2016 10:43:23 +0000
Message-ID: <15038.c215384119@nixpkgs.nixlore.dev>
In-Reply-To: <15038@nixpkgs.nixlore.dev>
References: <15038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15038#issuecomment-215384119
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Version can be bumped too

```
diff --git a/pkgs/tools/networking/siege/default.nix b/pkgs/tools/networking/siege/default.nix
index 48e2fc5..46dbc73 100644
--- a/pkgs/tools/networking/siege/default.nix
+++ b/pkgs/tools/networking/siege/default.nix
@@ -1,16 +1,17 @@
-{ stdenv, fetchurl, openssl }:
+{ stdenv, fetchurl, openssl, zlib }:

 stdenv.mkDerivation rec {
-  name = "siege-3.0.8";
+  name = "siege-4.0.1";

   src = fetchurl {
     url = "http://download.joedog.org/siege/${name}.tar.gz";
-    sha256 = "15xj0cl64mzf89i0jknqg37rkrcaqmgs4755l74b4nmp4bky7ddq";
+    sha256 = "0dr8k64s7zlhy3w8n1br0h6xd06p09p9809l9rp13isf10jp5pgx";
   };

   NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isLinux "-lgcc_s";

-  configureFlags = [ "--with-ssl=${openssl}" ];
+  configureFlags = [ "--with-ssl=${openssl.dev}" "--with-zlib=${zlib.dev}" ];
+  buildInputs = [ openssl zlib ];

   meta = with stdenv.lib; {
```
