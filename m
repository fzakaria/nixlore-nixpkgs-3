From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] [wine] fix build on darwin
Date: Tue, 10 Sep 2019 03:21:56 +0000
Message-ID: <68397.patch.8cae0800a2ca@nixpkgs.nixlore.dev>
In-Reply-To: <68397@nixpkgs.nixlore.dev>
References: <68397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68397/commits/8cae0800a2ca0735e57ff926d3ffaa2783896230
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/base.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
index d8b7b3dde31d..8b85d8273738 100644
--- a/pkgs/misc/emulators/wine/base.nix
+++ b/pkgs/misc/emulators/wine/base.nix
@@ -89,6 +89,15 @@ stdenv.mkDerivation ((lib.optionalAttrs (! isNull buildScript) {
   # and enable doCheck
   doCheck = false;
 
+  # the relevant check in configure.ac will fail under nix as we are not
+  # using the system supplied compiler tools. We will subsequently *not*
+  # pass `-mmacosx-version-min` in the LDFLAGS, and end up with a linked
+  # binary against 10.14 which *does* contain a __DATA,__dyld section and
+  # then horribly fail to run on Mojave.
+  postConfigure = lib.optional (stdenv.hostPlatform.isDarwin) ''
+    sed -i 's|-nostartfiles -nodefaultlibs|-nostartfiles -nodefaultlibs -mmacosx-version-min=10.7|g' loader/Makefile
+  '';
+
   postInstall = let
     links = prefix: pkg: "ln -s ${pkg} $out/${prefix}/${pkg.name}";
   in ''
