From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fontconfig: Allow setting default emoji font
Date: Thu, 29 Aug 2019 12:06:13 +0000
Message-ID: <67667.c526155365@nixpkgs.nixlore.dev>
In-Reply-To: <67667@nixpkgs.nixlore.dev>
References: <67667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67667#issuecomment-526155365
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a test, which depends on https://github.com/NixOS/nixpkgs/pull/67529.

And apparently it does not work with TwEmoji, even though it work with JoyPixels just fine:

```patch
--- a/nixos/tests/fontconfig-default-fonts.nix
+++ b/nixos/tests/fontconfig-default-fonts.nix
@@ -8,6 +8,7 @@ import ./make-test.nix ({ lib, ... }:
       noto-fonts-emoji
       cantarell-fonts
       twemoji-color-font
+      joypixels
       source-code-pro
       gentium
     ];
@@ -15,8 +16,9 @@ import ./make-test.nix ({ lib, ... }:
       serif = [ "Gentium Plus" ];
       sansSerif = [ "Cantarell" ];
       monospace = [ "Source Code Pro" ];
-      emoji = [ "Twitter Color Emoji" ];
+      emoji = [ "JoyPixels" ];
     };
+    nixpkgs.config.allowUnfree = true;
   };
 
   testScript = ''
@@ -27,6 +29,6 @@ import ./make-test.nix ({ lib, ... }:
     $machine->succeed("fc-match serif | grep '\"Gentium Plus\"'");
     $machine->succeed("fc-match sans-serif | grep '\"Cantarell\"'");
     $machine->succeed("fc-match monospace | grep '\"Source Code Pro\"'");
-    $machine->succeed("fc-match emoji | grep '\"Twitter Color Emoji\"'");
+    $machine->succeed("fc-match emoji | grep '\"JoyPixels\"'");
   '';
 })
```

At this point, I am tempted to just call it a quits and add a comment that you can only switch between Noto and JoyPixels :tired_face:
