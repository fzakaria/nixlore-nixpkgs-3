From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SHA hash incorrect for ghcjs-boot
Date: Wed, 04 Feb 2015 15:14:00 +0000
Message-ID: <6143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6143
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or at least they're arbitrarily not matching. The following patch appears to work, but it ought to be diagnosed as to why the mismatch occurred.

```
diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index e6798be..d2ee712 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -18,7 +18,7 @@ let
   ghcjsBoot = fetchgit {
     url = git://github.com/ghcjs/ghcjs-boot.git;
     rev = "5c7a71472d5a797e895914d3b82cea447a058793";
-    sha256 = "0dp97bgbnlr3sd9yfnk27p6dfv46fi26sn6y6qv1wxs5i29kmjav";
+    sha256 = "1c39qn5klcbpjdjwqqwkg4kn3frz5vpchv10rrd1awvlamx5ff0x";
     fetchSubmodules = true;
   };
   shims = fetchgit {
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6143
