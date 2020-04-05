From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xfce: add update script
Date: Sun, 05 Apr 2020 00:26:58 +0000
Message-ID: <84292.c609109008@nixpkgs.nixlore.dev>
In-Reply-To: <84292@nixpkgs.nixlore.dev>
References: <84292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84292#issuecomment-609109008
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo This isn't optimal, we should really make `mkXfceDerivation` much better, but it works:
```diff
diff --git a/pkgs/desktops/xfce/mkXfceDerivation.nix b/pkgs/desktops/xfce/mkXfceDerivation.nix
index b7dc8322569..3f38ecedb53 100644
--- a/pkgs/desktops/xfce/mkXfceDerivation.nix
+++ b/pkgs/desktops/xfce/mkXfceDerivation.nix
@@ -31,6 +31,7 @@ let
       homepage = "https://git.xfce.org/${category}/${pname}/about";
       license = licenses.gpl2; # some libraries are under LGPLv2+
       platforms = platforms.linux;
+      pos = builtins.unsafeGetAttrPos "pname" args;
     };
   };
 

```
