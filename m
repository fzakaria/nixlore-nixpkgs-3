From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fef
Date: Sun, 15 Oct 2017 05:45:19 +0000
Message-ID: <30428.patch.c8f65872b847@nixpkgs.nixlore.dev>
In-Reply-To: <30428@nixpkgs.nixlore.dev>
References: <30428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30428/commits/c8f65872b847e3ae3c02126d722ac50d80835b19
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh
index 5f245b530bf8..2fbb8b1080e9 100644
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh
@@ -1,10 +1,8 @@
 source $stdenv/setup
 
-mkdir -p $out/share/xml/dtd/docbook
-cd $out/share/xml/dtd/docbook
-# The symlink is for compatibility and should be removed when derivations refer to
-# share/xml instead of xml
-ln -s $out/share/xml $out/xml
+dir=$out/share/${stdenv.lib.replaceStrings [ "-xml" ] [ "" ] name}/dtd
+mkdir -p $dir
+cd $dir
 unpackFile $src
 find . -type f -exec chmod -x {} \;
 eval "$postInstall"
