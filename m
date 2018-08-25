From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: update default 5 -> 6
Date: Sat, 25 Aug 2018 19:45:27 +0000
Message-ID: <39986.c415992256@nixpkgs.nixlore.dev>
In-Reply-To: <39986@nixpkgs.nixlore.dev>
References: <39986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39986#issuecomment-415992256
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must have been thinking of ncurses, not libxml2. Removing it seems to work, should we do that in the stdenv or can we just drop it everywhere?

```diff
diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
index 787a48416ab..78583906273 100644
--- a/pkgs/development/compilers/llvm/6/llvm.nix
+++ b/pkgs/development/compilers/llvm/6/llvm.nix
@@ -4,7 +4,6 @@
 , python
 , libffi
 , libbfd
-, libxml2
 , ncurses
 , version
 , release_version
@@ -36,7 +35,7 @@ in stdenv.mkDerivation (rec {
   nativeBuildInputs = [ cmake python ]
     ++ stdenv.lib.optional enableManpages python.pkgs.sphinx;
 
-  buildInputs = [ libxml2 libffi ];
+  buildInputs = [ libffi ];
 
   propagatedBuildInputs = [ ncurses zlib ];
```
