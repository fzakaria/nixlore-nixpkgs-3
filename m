From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] docbook: put DTDs in $out/share/xml instead of $out/xml
Date: Mon, 16 Oct 2017 00:43:39 +0000
Message-ID: <30457.patch.d433a96fe712@nixpkgs.nixlore.dev>
In-Reply-To: <30457@nixpkgs.nixlore.dev>
References: <30457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30457/commits/d433a96fe7123d5ea7df176ef4cb0b5db749cb62
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh
index 8b52ebd70b44..5f245b530bf8 100644
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh
@@ -1,7 +1,10 @@
 source $stdenv/setup
 
-mkdir -p $out/xml/dtd/docbook
-cd $out/xml/dtd/docbook
+mkdir -p $out/share/xml/dtd/docbook
+cd $out/share/xml/dtd/docbook
+# The symlink is for compatibility and should be removed when derivations refer to
+# share/xml instead of xml
+ln -s $out/share/xml $out/xml
 unpackFile $src
 find . -type f -exec chmod -x {} \;
 eval "$postInstall"
