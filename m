From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build pkgsStatic.mariadb.connector-c
Date: Tue, 11 Dec 2018 22:42:49 +0000
Message-ID: <51885.c446390914@nixpkgs.nixlore.dev>
In-Reply-To: <51885@nixpkgs.nixlore.dev>
References: <51885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51885#issuecomment-446390914
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the connector-c builds both static and shared by default. I also can't find a way to disable shared for connector-c. It's probably okay to leave for now:

```
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 687e38dcc3a..f664dcb851b 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -139,6 +139,9 @@ in {
     # it doesn’t like the --disable-shared flag
     stdenv = super.stdenv;
   };
+  mariadb = super.mariadb.override {
+    stdenv = super.stdenv;
+  };
 
   darwin = super.darwin // {
     libiconv = super.darwin.libiconv.override {
```

This will just use the original stdenv & avoid the -static flag.
