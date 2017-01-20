From: "tkatchev" <tkatchev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swig: fix problem similar to #16161.
Date: Fri, 20 Jan 2017 10:51:26 +0000
Message-ID: <22000.patch.cf8ca492af07@nixpkgs.nixlore.dev>
In-Reply-To: <22000@nixpkgs.nixlore.dev>
References: <22000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22000/commits/cf8ca492af0704bece4dbdc125cea75532f8786a
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/swig/3.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/swig/3.x.nix b/pkgs/development/tools/misc/swig/3.x.nix
index 2d5358b2255f..dfcfe7c9e897 100644
--- a/pkgs/development/tools/misc/swig/3.x.nix
+++ b/pkgs/development/tools/misc/swig/3.x.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoconf automake libtool bison ];
   buildInputs = [ pcre ];
 
+  configureFlags = "--without-tcl";
+
   postPatch = ''
     # Disable ccache documentation as it need yodl
     sed -i '/man1/d' CCache/Makefile.in
