From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build google-chrome-dev
Date: Fri, 02 Sep 2016 18:33:12 +0000
Message-ID: <18225.c244454144@nixpkgs.nixlore.dev>
In-Reply-To: <18225@nixpkgs.nixlore.dev>
References: <18225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18225#issuecomment-244454144
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following change seems to fix it:

``` diff
diff --git i/pkgs/applications/networking/browsers/google-chrome/default.nix w/pkgs/applications/networking/browsers/google-chrome/default.nix
index 1550d35..f031131 100644
--- i/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ w/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -70,8 +70,8 @@ in stdenv.mkDerivation rec {

   installPhase = ''
     case ${channel} in
-      beta) appname=chrome-beta      dist=beta     ;;
-      dev)  appname=chrome-unstable  dist=unstable ;;
+      beta) appname=chrome           dist=beta     ;;
+      dev)  appname=chrome           dist=unstable ;;
       *)    appname=chrome           dist=stable   ;;
     esac

```
