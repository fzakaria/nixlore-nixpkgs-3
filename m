From: "Informatic" <Informatic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chef-dk is broken and missing some utils
Date: Wed, 15 Dec 2021 13:29:02 +0000
Message-ID: <70171.c994792096@nixpkgs.nixlore.dev>
In-Reply-To: <70171@nixpkgs.nixlore.dev>
References: <70171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70171#issuecomment-994792096
X-GitHub-Login: Informatic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After initial testing this seems to work. Are there any downsides to using `bundlerApp` here? (except for the fact that we need to list out executables to be exposed)

```diff
--- /nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/development/tools/chefdk/default.nix        1970-01-01 01:00:01.000000000 +0100
+++ default.nix 2021-12-15 14:14:56.060127603 +0100
@@ -1,16 +1,17 @@
-{ lib, bundlerEnv, bundlerUpdateScript, ruby, perl, autoconf }:
+{ lib, bundlerApp, bundlerUpdateScript, ruby, perl, autoconf }:
 
-bundlerEnv {
+bundlerApp {
   pname = "chef-dk";
-  version = "4.13.3";
 
   inherit ruby;
   gemdir = ./.;
 
   buildInputs = [ perl autoconf ];
 
+  exes = [ "berks" "chef" "chef-cli" "chef-vault" "chef-zero" "foodcritic" "kitchen" "knife" "ohai" ];
+
   passthru.updateScript = bundlerUpdateScript "chefdk";
 
   meta = with lib; {
     description = "A streamlined development and deployment workflow for Chef platform";
     homepage    = "https://downloads.chef.io/chef-dk/";
```
