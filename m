From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxlinuxprintutil: init at 1.1.1-1
Date: Mon, 22 Jul 2019 08:40:43 +0000
Message-ID: <65250.c513698369@nixpkgs.nixlore.dev>
In-Reply-To: <65250@nixpkgs.nixlore.dev>
References: <65250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65250#issuecomment-513698369
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no worries 😄

```diff
diff --git a/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix b/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix
index 8082dd1857f..7965b591afb 100644
--- a/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix
+++ b/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix
@@ -16,8 +16,16 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # replaces references to “path/to/fxlputil” via $0 that are broken by our wrapProgram
+    # with /nix/store/fxlinuxprintutil/bin/fxlputil
     ./fxlputil.patch
+
+    # replaces the code that looks for Tcl packages in the working directory and /usr/lib
+    # or /usr/lib64 with /nix/store/fxlinuxprintutil/lib
     ./fxlputil.tcl.patch
+
+    # replaces the code that looks for X11’s locale.alias in /usr/share/X11/locale or
+    # /usr/lib/X11/locale with /nix/store/libX11/share/X11/locale
     (substituteAll {
       src = ./fxlocalechk.tcl.patch;
       inherit (xorg) libX11;
```
