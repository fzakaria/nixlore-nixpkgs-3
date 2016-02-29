From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gogs: FIX `public` and `templates` use from `bin`
Date: Mon, 29 Feb 2016 04:23:15 +0000
Message-ID: <13566.patch.c49147407d92@nixpkgs.nixlore.dev>
In-Reply-To: <13566@nixpkgs.nixlore.dev>
References: <13566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13566/commits/c49147407d92a3bf8bce0003a9fdcb2a979e5fec
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gogs/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
index 1e237b706152..9ba36c4311dd 100644
--- a/pkgs/applications/version-management/gogs/default.nix
+++ b/pkgs/applications/version-management/gogs/default.nix
@@ -8,13 +8,17 @@ buildGoPackage rec {
   buildInputs = [ makeWrapper ];
   buildFlags = stdenv.lib.optional (sqliteSupport) "-tags sqlite";
   goPackagePath = "github.com/gogits/gogs";
+  outputs = [ "out" "bin" "data" ];
 
   postInstall = ''
+    mkdir $data
+    cp -R $src/{public,templates} $data
+
     wrapProgram $bin/bin/gogs \
       --prefix PATH : ${git}/bin \
       --run 'export GOGS_WORK_DIR=''${GOGS_WORK_DIR:-$PWD}' \
       --run 'cd "$GOGS_WORK_DIR"' \
-      --run "ln -fs $out/share/go/src/${goPackagePath}/{public,templates} ."
+      --run "ln -fs $data/{public,templates} ."
   '';
 
   src = fetchgit {
