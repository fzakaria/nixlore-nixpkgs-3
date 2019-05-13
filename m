From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] dvisvgm: kludge LDFLAGS to fix build :/
Date: Mon, 13 May 2019 20:51:05 +0000
Message-ID: <61469.patch.a80889798e4c@nixpkgs.nixlore.dev>
In-Reply-To: <61469@nixpkgs.nixlore.dev>
References: <61469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61469/commits/a80889798e4c7146e95e5a861d300ca6894692b3
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 304699fdf02e..7444ffc940a4 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -257,7 +257,9 @@ dvisvgm = stdenv.mkDerivation {
   preConfigure = "cd texk/dvisvgm";
 
   configureFlags = common.configureFlags
-    ++ [ "--with-system-kpathsea" "--with-system-libgs" ];
+    ++ [ "--with-system-kpathsea" /* "--enable-bundled-libs" "--enable-static=no"*/ /*"--with-gs=yes" "--with-system-libgs" "--disable-debug"*/ ];
+
+  NIX_CFLAGS_LINK = [ "-ldl" "-lgs" ];
 
   enableParallelBuilding = true;
 };
