From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libev appears to build properly in OS X
Date: Wed, 04 Feb 2015 18:38:04 +0000
Message-ID: <6149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6149
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it's not part of the platforms list:

```
diff --git a/pkgs/development/libraries/libev/default.nix b/pkgs/development/libraries/libev/default.nix
index b0c74c9..c2833c3 100644
--- a/pkgs/development/libraries/libev/default.nix
+++ b/pkgs/development/libraries/libev/default.nix
@@ -21,6 +21,6 @@ rec {
       a.lib.maintainers.raskin
     ];
     platforms = with a.lib.platforms;
-      linux ++ freebsd;
+      linux ++ freebsd ++ darwin;
   };
 }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6149
