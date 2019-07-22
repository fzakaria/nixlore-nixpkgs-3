From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxlinuxprintutil: init at 1.1.1-1
Date: Mon, 22 Jul 2019 08:53:41 +0000
Message-ID: <65250.c513702971@nixpkgs.nixlore.dev>
In-Reply-To: <65250@nixpkgs.nixlore.dev>
References: <65250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65250#issuecomment-513702971
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved misc/cups/drivers/fxlinuxprintutil to misc/cups/fxlinuxprintutil

```diff
diff --git a/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix b/pkgs/misc/cups/fxlinuxprintutil/default.nix
similarity index 100%
rename from pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix
rename to pkgs/misc/cups/fxlinuxprintutil/default.nix
diff --git a/pkgs/misc/cups/drivers/fxlinuxprintutil/fxlocalechk.tcl.patch b/pkgs/misc/cups/fxlinuxprintutil/fxlocalechk.tcl.patch
similarity index 100%
rename from pkgs/misc/cups/drivers/fxlinuxprintutil/fxlocalechk.tcl.patch
rename to pkgs/misc/cups/fxlinuxprintutil/fxlocalechk.tcl.patch
diff --git a/pkgs/misc/cups/drivers/fxlinuxprintutil/fxlputil.patch b/pkgs/misc/cups/fxlinuxprintutil/fxlputil.patch
similarity index 100%
rename from pkgs/misc/cups/drivers/fxlinuxprintutil/fxlputil.patch
rename to pkgs/misc/cups/fxlinuxprintutil/fxlputil.patch
diff --git a/pkgs/misc/cups/drivers/fxlinuxprintutil/fxlputil.tcl.patch b/pkgs/misc/cups/fxlinuxprintutil/fxlputil.tcl.patch
similarity index 100%
rename from pkgs/misc/cups/drivers/fxlinuxprintutil/fxlputil.tcl.patch
rename to pkgs/misc/cups/fxlinuxprintutil/fxlputil.tcl.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 851f5b0133f..8d63a12e629 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23912,7 +23912,6 @@ in
   brlaser = callPackage ../misc/cups/drivers/brlaser { };
 
   fxlinuxprint = callPackage ../misc/cups/drivers/fxlinuxprint { };
-  fxlinuxprintutil = callPackage ../misc/cups/drivers/fxlinuxprintutil { };
 
   brscan4 = callPackage ../applications/graphics/sane/backends/brscan4 { };
 
@@ -23957,6 +23956,8 @@ in
 
   splix = callPackage ../misc/cups/drivers/splix { };
 
+  fxlinuxprintutil = callPackage ../misc/cups/fxlinuxprintutil { };
+
   steamcontroller = callPackage ../misc/drivers/steamcontroller { };
 
   stern = callPackage ../applications/networking/cluster/stern { };
```
