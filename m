From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox build broken on NixOS 15.09
Date: Tue, 16 Feb 2016 10:22:50 +0000
Message-ID: <13026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13026
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A firefox
...
configure:24873: checking for sqlite3 >= 3.9.1
configure: error: Library requirements (sqlite3 >= 3.9.1) not met; [...]
```

I tried to fix it with this patch, but that didn't work:

``` patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f641bc..631d4d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8274,6 +8274,14 @@ let

   sqlite = lowPrio (callPackage ../development/libraries/sqlite { });

+  sqlite39 = sqlite.overrideDerivation (oldAttrs: {
+    name = "sqlite-3.9.2";
+    src = fetchurl {
+      url = "http://sqlite.org/2015/sqlite-autoconf-3090200.tar.gz";
+      sha1 = "dae1ae5297fece9671ae0c434a7ecd0cda09c76a";
+    };
+  });
+
   sqlite3_analyzer = lowPrio (callPackage ../development/libraries/sqlite/sqlite3_analyzer.nix { });

   sqlite-amalgamation = callPackage ../development/libraries/sqlite-amalgamation { };
@@ -11540,6 +11548,7 @@ let
     inherit (pythonPackages) pysqlite;
     libpng = libpng_apng;
     enableGTK3 = false;
+    sqlite = sqlite39;
   }) firefox firefox-esr;

   firefox-wrapper = wrapFirefox { browser = pkgs.firefox; };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13026
