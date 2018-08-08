From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phrasendrescher: 1.0 -> 1.2.2b
Date: Wed, 08 Aug 2018 01:51:29 +0000
Message-ID: <36661.c411257629@nixpkgs.nixlore.dev>
In-Reply-To: <36661@nixpkgs.nixlore.dev>
References: <36661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36661#issuecomment-411257629
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm, @Mic92 

Right, it looks fishy, took a look at the build, there was a big warning:

```
#########################################################
#  not building plugins                                 #
#  (use --with-plugins if you want to build plugins)    #
#########################################################
``` 

```diff
diff --git a/pkgs/tools/security/phrasendrescher/default.nix b/pkgs/tools/security/phrasendrescher/default.nix
index 9fbeb3541ca..189190ab0bf 100644
--- a/pkgs/tools/security/phrasendrescher/default.nix
+++ b/pkgs/tools/security/phrasendrescher/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, openssl }:
+{ stdenv, fetchurl, openssl, libssh2, gpgme }:

 stdenv.mkDerivation rec {
   name = "phrasendrescher-${version}";
@@ -9,7 +9,9 @@ stdenv.mkDerivation rec {
     sha256 = "0bkiy9dlc1rqicl7g5sbfhgqlyqms4s66lcawwhhbl9d60y72ghs";
   };

-  buildInputs = [ openssl ];
+  buildInputs = [ openssl libssh2 gpgme ];
+
+  configureFlags = "--with-plugins";

   meta = with stdenv.lib; {
     description = "Cracking tool that finds passphrases of SSH keys";
```

It seems to run better after doing that.

```
~/tmp/nixpkgs/nixpkgs-36661 $ result/bin/pd
phrasen|drescher 1.2.2b - the passphrase cracker
Copyright (C) 2008 Nico Leidecker; http://www.leidecker.info

Usage: result/bin/pd plugin [options] credentials
Please choose a plugin first or use -h for more help
Available plugins:
  http-raw  ssh  enc-file  pkey  mssql

Set the plugin directory in the environment variable PD_PLUGINS if required.
```
