From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.python27Packages.Babel tests fail with unicode error
Date: Mon, 16 Dec 2019 00:48:10 +0000
Message-ID: <74904.c565866009@nixpkgs.nixlore.dev>
In-Reply-To: <74904@nixpkgs.nixlore.dev>
References: <74904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74904#issuecomment-565866009
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dropping `glibcLocales` and setting the locale to `C.UTF-8` for Python 2 might fix it.

@jtojnar This does not suffice for me; with this diff on top of #75676
```diff
% git --no-pager diff 
diff --git a/pkgs/development/python-modules/Babel/default.nix b/pkgs/development/python-modules/Babel/default.nix
index 7aa743c06b2..8df9bdcf8da 100644
--- a/pkgs/development/python-modules/Babel/default.nix
+++ b/pkgs/development/python-modules/Babel/default.nix
@@ -15,13 +15,17 @@ buildPythonPackage rec {
     # Without this, tests fail with a unicode error on Python < 3
     # (checked with 2.7) if glibc is used, see:
     # https://github.com/NixOS/nixpkgs/issues/74904
-    ++ lib.optionals (!isPy3k && stdenv.hostPlatform.libc == "glibc") [ glibcLocales ];
+    ;
 
   doCheck = !stdenv.isDarwin
     # Test failure on musl when Python < 3 (checked with 2.7) is used:
     # https://github.com/NixOS/nixpkgs/issues/74904 (like above).
     && !(stdenv.hostPlatform.isMusl && !isPy3k);
 
+  preCheck = ''
+    export LC_ALL="C.UTF-8"
+  '';
+
   meta = with lib; {
     homepage = http://babel.edgewall.org;
     description = "A collection of tools for internationalizing Python applications";
```
(or commit at https://github.com/nh2/nixpkgs/commit/fdf5da64362425fb1da0d3a64f20b2d20983af83) it still fails with the error on `python27Packages.Babel`. So it seems `glibcLocales` is needed on Python 2.7 with glibc.
