From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brightnessctl: udev process failed with exit code 1
Date: Tue, 25 Dec 2018 11:45:47 +0000
Message-ID: <44975.c449843589@nixpkgs.nixlore.dev>
In-Reply-To: <44975@nixpkgs.nixlore.dev>
References: <44975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44975#issuecomment-449843589
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell the chgrp target is not expanded by udev, while it is in a shell. Removing the wildcard substitute reverts it to `%k` and that makes it work for me.

```diff
diff --git a/pkgs/misc/brightnessctl/default.nix b/pkgs/misc/brightnessctl/default.nix
index b8821d335b2..091ad602d6c 100644
--- a/pkgs/misc/brightnessctl/default.nix
+++ b/pkgs/misc/brightnessctl/default.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace 90-brightnessctl.rules --replace /bin/ ${coreutils}/bin/
-    substituteInPlace 90-brightnessctl.rules --replace %k '*'
   '';
 
   meta = {

```
