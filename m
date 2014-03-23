From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] icedtea: Workaround javaws/web plugin start-up error
Date: Sun, 23 Mar 2014 20:49:21 +0000
Message-ID: <2018.patch.be8667627a06@nixpkgs.nixlore.dev>
In-Reply-To: <2018@nixpkgs.nixlore.dev>
References: <2018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2018/commits/be8667627a060f9e4ee76751f9a703bcde2b3ebe
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a workaround to avoid the error: "java.io.IOException: RSA premaster
secret error".

In Java Web Start and the Java web plugin, there seems to be a Java policy
that prevents untrusted code from being loaded, and (probably for security
reasons) it doesn't like the files in the JDK's lib/icedtea/jre/lib/ext
directory to be symlinks.

Worked around it by copying those files instead of symlinking them.
---
 pkgs/development/compilers/icedtea/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/icedtea/default.nix b/pkgs/development/compilers/icedtea/default.nix
index 42a719d64d35..a8f9617a6340 100644
--- a/pkgs/development/compilers/icedtea/default.nix
+++ b/pkgs/development/compilers/icedtea/default.nix
@@ -119,6 +119,10 @@ with srcInfo; stdenv.mkDerivation {
     mkdir $out/lib/icedtea/jre
     lndir $jre/lib/icedtea/jre $out/lib/icedtea/jre
 
+    # The following files cannot be symlinked, as it seems to violate Java security policies
+    rm $out/lib/icedtea/jre/lib/ext/*
+    cp $jre/lib/icedtea/jre/lib/ext/* $out/lib/icedtea/jre/lib/ext/
+
     rm -rf $out/lib/icedtea/jre/bin
     ln -s $out/lib/icedtea/bin $out/lib/icedtea/jre/bin
 
