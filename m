From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark-cli: error nixos-rebuild build
Date: Sun, 28 Jul 2019 07:28:10 +0000
Message-ID: <65474.c515739848@nixpkgs.nixlore.dev>
In-Reply-To: <65474@nixpkgs.nixlore.dev>
References: <65474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65474#issuecomment-515739848
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @FRidh found error.
Need apply this patch
```
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -345,8 +345,8 @@ stdenv.mkDerivation {
           "-I" "${cups.dev}/include"
         ]
         ++ lib.optionals (mysql != null) [
-          "-L" "${mysql.out}/lib"
-          "-I" "${mysql.out}/include"
+          "-L" "${mysql.connector-c}/lib"
+          "-I" "${mysql.connector-c}/include"
         ]
     );
```
or better to apply this PR - https://github.com/NixOS/nixpkgs/pull/65222 ?
