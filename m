From: "Jean-Marie Gaillourdet" <jm@gaillourdet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] scala_2_11: move text files from $out to appropriate subdirs
Date: Sun, 19 Jan 2020 19:10:20 +0000
Message-ID: <78042.patch.3017d813df94@nixpkgs.nixlore.dev>
In-Reply-To: <78042@nixpkgs.nixlore.dev>
References: <78042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78042/commits/3017d813df94ec30537eca48ef57f33dcf07b207
X-GitHub-Login: jm-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, this package installed files called LICENSE and NOTICE at the
profile root directory. Which conflicts with other packages with the
same issue. Those files reside now in $out/share/doc/scala/.
---
 pkgs/development/compilers/scala/2.11.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/scala/2.11.nix b/pkgs/development/compilers/scala/2.11.nix
index a1f803b67193..db1a8f4edcad 100644
--- a/pkgs/development/compilers/scala/2.11.nix
+++ b/pkgs/development/compilers/scala/2.11.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
     rm "bin/"*.bat
     mv * $out
 
+    # put docs in correct subdirectory
+    mkdir -p $out/share/doc
+    mv $out/doc $out/share/doc/${name}
+    mv $out/man $out/share/man
+
     for p in $(ls $out/bin/) ; do
       wrapProgram $out/bin/$p \
         --prefix PATH ":" ${coreutils}/bin \
