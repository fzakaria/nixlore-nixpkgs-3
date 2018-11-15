From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Thu, 15 Nov 2018 20:06:51 +0000
Message-ID: <50382.c439172956@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#issuecomment-439172956
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

range-diff v1 -> v2

```diff
1:  f4f6217cfb1 = 1:  f4f6217cfb1 altcoins: remove haskellPackages from input arguments
2:  31b93d6b70e = 2:  31b93d6b70e python: pycoin: init at 0.80
3:  c6018ab3f51 = 3:  c6018ab3f51 python: apply-default: init at 0.1.1
4:  f8b62675675 = 4:  f8b62675675 python: jsonrpcserver: init at 3.5.6
5:  a769c143ff6 ! 5:  9232550f85b spruned: init at 0.0.4b4

@@ -14,7 +14,7 @@
    bitcoin  = libsForQt5.callPackage ./bitcoin.nix { miniupnpc = miniupnpc_2; withGui = true; };
    bitcoind = callPackage ./bitcoin.nix { miniupnpc = miniupnpc_2; withGui = false; };
    clightning = callPackage ./clightning.nix { };
-+  spruned = callPackage ./spruned { pythonPackages = python3.pkgs; };
++  spruned = callPackage ./spruned { };
  
    bitcoin-abc  = libsForQt5.callPackage ./bitcoin-abc.nix { boost = boost165; withGui = true; };
    bitcoind-abc = callPackage ./bitcoin-abc.nix { boost = boost165; withGui = false; };
@@ -24,12 +24,14 @@
 --- /dev/null
 +++ b/pkgs/applications/altcoins/spruned/default.nix
 @@
-+{ stdenv, pythonPackages }:
++{ stdenv, python3 }:
 +
++let
++  pythonPackages = python3.pkgs;
++in
 +with stdenv.lib;
 +pythonPackages.buildPythonApplication rec {
 +  pname = "spruned";
-+  name = "${pname}-${version}";
 +  version = "0.0.4b4";
 +
 +  src = pythonPackages.fetchPypi {
@@ -58,7 +60,8 @@
 +      --replace 'aiohttp==3.0.0b0' aiohttp \
 +      --replace 'daemonize==2.4.7' daemonize \
 +      --replace 'async-timeout==2.0.1' async-timeout \
-+      --replace 'jsonrpcserver==3.5.3' jsonrpcserver
++      --replace 'jsonrpcserver==3.5.3' jsonrpcserver \
++      --replace 'plyvel==0.9.0' plyvel
 +  '';
 +
 +  doCheck = false;



6:  4cba35865e1 ! 6:  3ff5cc8aa37 nixos/spruned: init module

@@ -37,16 +37,10 @@
 +{
 +  options = {
 +    services.spruned = {
-+      enable = mkOption {
-+        type = types.bool;
-+        default = false;
-+        description = ''
-+          Whether or not to enable the spruned lightweight Bitcoin pseudonode
-+          daemon service.
-+        '';
-+      };
++      enable = mkEnableOption "The spruned lightweight Bitcoin pseudonode daemon service";
 +      dataDir = mkOption {
-+        type = types.string;
++        type = types.str;
++        default = "/var/lib/spruned";
 +        description = ''
 +          Directory to store cached block data and spruned logs.
 +        '';
@@ -59,7 +53,7 @@
 +        '';
 +      };
 +      extraArguments = mkOption {
-+        type = types.string;
++        type = types.separatedString " ";
 +        example = "--mempoolsize 20 --debug";
 +        default = "";
 +        description = ''
```
