From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] A Makefile to build nixos manual
Date: Mon, 21 Jul 2014 13:52:40 +0000
Message-ID: <3333.patch.0fd7b834d429@nixpkgs.nixlore.dev>
In-Reply-To: <3333@nixpkgs.nixlore.dev>
References: <3333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3333/commits/0fd7b834d4298d205efde553ab275d92c08623b6
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is copy/pasted from /doc/Makefile with these additions:

- `options-db.xml` is generated with empty content if it does not exist
  yet ;
- `version` is generated with empty content if it does not exist yet
---
 nixos/doc/manual/Makefile | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 nixos/doc/manual/Makefile

diff --git a/nixos/doc/manual/Makefile b/nixos/doc/manual/Makefile
new file mode 100644
index 000000000000..8f802e3d2f2e
--- /dev/null
+++ b/nixos/doc/manual/Makefile
@@ -0,0 +1,32 @@
+# You may need to override this.
+
+docbookxsl = $(HOME)/.nix-profile/xml/xsl/docbook
+dblatex = dblatex
+
+XMLLINT = xmllint --catalogs
+XSLTPROC = xsltproc --catalogs \
+ --param section.autolabel 1 \
+ --param section.label.includes.component.label 1 \
+ --param html.stylesheet \'style.css\' \
+ --param xref.with.number.and.title 1 \
+ --param toc.section.depth 3 \
+ --param admon.style \'\' \
+ --param callout.graphics.extension \'.gif\'
+
+all: manual.html manual.pdf
+
+manual.html: *.xml options-db.xml version
+	$(XSLTPROC) --nonet --xinclude --output manual.html \
+	  $(docbookxsl)/xhtml/docbook.xsl manual.xml
+
+manual.pdf: *.xml options-db.xml version
+	$(dblatex) \
+	  -P doc.collab.show=0 \
+	  -P latex.output.revhistory=0 \
+	  manual.xml
+
+options-db.xml:
+	echo '<refentry xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude"></refentry>' > options-db.xml
+
+version:
+	echo 'Local Snapshot' > version
