From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flash plugin via PPAPI -> NPAPI: how should I add this package?
Date: Sun, 25 Oct 2015 13:30:00 +0000
Message-ID: <10591.c150923423@nixpkgs.nixlore.dev>
In-Reply-To: <10591@nixpkgs.nixlore.dev>
References: <10591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10591#issuecomment-150923423
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see the plugins are in separate outputs already. Therefore, after applying

``` diff
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 9a7f4a2..d2b346f 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -90,5 +90,6 @@ in stdenv.mkDerivation {

   passthru = {
     mkDerivation = chromium.mkChromiumDerivation;
+    inherit (chromium) plugins;
   };
 }
```

... you can just use `"${chromium.plugins.flash}/lib/libpepflashplayer.so"`.
