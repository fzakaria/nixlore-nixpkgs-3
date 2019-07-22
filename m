From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxlinuxprintutil: init at 1.1.1-1
Date: Mon, 22 Jul 2019 09:00:30 +0000
Message-ID: <65250.c513705424@nixpkgs.nixlore.dev>
In-Reply-To: <65250@nixpkgs.nixlore.dev>
References: <65250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65250#issuecomment-513705424
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved misc/cups/fxlinuxprintutil to tools/misc/fxlinuxprintutil

```diff
diff --git a/pkgs/misc/cups/fxlinuxprintutil/default.nix b/pkgs/tools/misc/fxlinuxprintutil/default.nix
similarity index 100%
rename from pkgs/misc/cups/fxlinuxprintutil/default.nix
rename to pkgs/tools/misc/fxlinuxprintutil/default.nix
diff --git a/pkgs/misc/cups/fxlinuxprintutil/fxlocalechk.tcl.patch b/pkgs/tools/misc/fxlinuxprintutil/fxlocalechk.tcl.patch
similarity index 100%
rename from pkgs/misc/cups/fxlinuxprintutil/fxlocalechk.tcl.patch
rename to pkgs/tools/misc/fxlinuxprintutil/fxlocalechk.tcl.patch
diff --git a/pkgs/misc/cups/fxlinuxprintutil/fxlputil.patch b/pkgs/tools/misc/fxlinuxprintutil/fxlputil.patch
similarity index 100%
rename from pkgs/misc/cups/fxlinuxprintutil/fxlputil.patch
rename to pkgs/tools/misc/fxlinuxprintutil/fxlputil.patch
diff --git a/pkgs/misc/cups/fxlinuxprintutil/fxlputil.tcl.patch b/pkgs/tools/misc/fxlinuxprintutil/fxlputil.tcl.patch
similarity index 100%
rename from pkgs/misc/cups/fxlinuxprintutil/fxlputil.tcl.patch
rename to pkgs/tools/misc/fxlinuxprintutil/fxlputil.tcl.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d63a12e629..1dff6fdf6d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -782,6 +782,8 @@ in
 
   ezstream = callPackage ../tools/audio/ezstream { };
 
+  fxlinuxprintutil = callPackage ../tools/misc/fxlinuxprintutil { };
+
   genymotion = callPackage ../development/mobile/genymotion { };
 
   gamecube-tools = callPackage ../development/tools/gamecube-tools { };
@@ -23956,8 +23958,6 @@ in
 
   splix = callPackage ../misc/cups/drivers/splix { };
 
-  fxlinuxprintutil = callPackage ../misc/cups/fxlinuxprintutil { };
-
   steamcontroller = callPackage ../misc/drivers/steamcontroller { };
 
   stern = callPackage ../applications/networking/cluster/stern { };
```
