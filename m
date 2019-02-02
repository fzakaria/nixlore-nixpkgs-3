From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rink: init at 0.4.4
Date: Sat, 02 Feb 2019 10:24:47 +0000
Message-ID: <55077.c459953831@nixpkgs.nixlore.dev>
In-Reply-To: <55077@nixpkgs.nixlore.dev>
References: <55077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55077#issuecomment-459953831
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--- a/pkgs/applications/science/misc/rink/default.nix
+++ b/pkgs/applications/science/misc/rink/default.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
   meta = with stdenv.lib; {
     description = "Unit-aware calculator";
     homepage = http://rink.tiffnix.com;
-    license = [ licenses.mpl2 licenses.gpl3 ];
-    maintainers = maintainers.sb0;
+    license = with licenses; [ mpl20 gpl3 ];
+    maintainers = [ maintainers.sb0 ];
   };
 }
```
