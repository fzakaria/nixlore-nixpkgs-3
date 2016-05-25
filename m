From: "Florent Becker" <Florent.Becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bup: add ${git} to the $PATH of the wrapper
Date: Wed, 25 May 2016 09:47:21 +0000
Message-ID: <15691.patch.a4eb72813d62@nixpkgs.nixlore.dev>
In-Reply-To: <15691@nixpkgs.nixlore.dev>
References: <15691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15691/commits/a4eb72813d62506880c32e418383332f5a5e0b6c
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, bup tries to run git from the user's PATH, which may or may not
exist.
---
 pkgs/tools/backup/bup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/bup/default.nix b/pkgs/tools/backup/bup/default.nix
index b4efe9fb441f..af5116eaa724 100644
--- a/pkgs/tools/backup/bup/default.nix
+++ b/pkgs/tools/backup/bup/default.nix
@@ -42,8 +42,8 @@ stdenv.mkDerivation rec {
     "LIBDIR=$(out)/lib/bup"
   ];
 
-  postInstall = optionalString (elem stdenv.system platforms.linux) ''
-    wrapProgram $out/bin/bup --prefix PYTHONPATH : \
+  postInstall = ''wrapProgram $out/bin/bup --prefix PATH : ${git}/bin ''
+   + optionalString (elem stdenv.system platforms.linux) '' --prefix PYTHONPATH : \
       ${stdenv.lib.concatStringsSep ":"
           (map (path: "$(toPythonPath ${path})") [ pyxattr pylibacl setuptools fuse ])}
   '';
