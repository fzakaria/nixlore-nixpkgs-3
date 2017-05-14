From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff fix 404 Error on build 4.0.7-5 to 4.0.7-6
Date: Sun, 14 May 2017 14:33:38 +0000
Message-ID: <25742.c301317091@nixpkgs.nixlore.dev>
In-Reply-To: <25742@nixpkgs.nixlore.dev>
References: <25742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25742#issuecomment-301317091
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About cvc4, it seems that the URL is no longer valid. It now redirects to the home page, so the proposed hash is wrong.

There are a few valid URLs (e.g., http://cvc4.cs.stanford.edu/downloads/builds/src/unstable/cvc4-2017-05-14.tar.gz), but I doubt any of them will stay valid long enough.

Maybe the following patch could be OK (briefly tested on MacOS: builds and runs).

~~~
diff --git a/pkgs/applications/science/logic/cvc4/default.nix b/pkgs/applications/science/logic/cvc4/default.nix
index 91ee4e4189..20356df6db 100644
--- a/pkgs/applications/science/logic/cvc4/default.nix
+++ b/pkgs/applications/science/logic/cvc4/default.nix
@@ -2,11 +2,11 @@

 stdenv.mkDerivation rec {
   name = "cvc4-${version}";
-  version = "1.5pre-smtcomp2016";
+  version = "1.5pre-20170514";

   src = fetchurl {
-    url = "http://cvc4.cs.nyu.edu/builds/src/cvc4-${version}.tar.gz";
-    sha256 = "15wz0plfc9q8acrwq1ljgsgqmh8pyz5alzv5xpchvv9w76lvj2zf";
+    url = http://cvc4.cs.stanford.edu/downloads/builds/src/unstable/latest-unstable.tar.gz;
+    sha256 = "0d56q7llx78f5mbhx6n4qhbq8c1pjl9a5azx823q7zyj70rmrwlq";
   };

   buildInputs = [ gmp cln pkgconfig readline swig libantlr3c boost jdk autoreconfHook python2 ];
~~~
