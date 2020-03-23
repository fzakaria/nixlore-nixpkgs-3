From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/builders: nerdfonts doc
Date: Mon, 23 Mar 2020 01:58:39 +0000
Message-ID: <83174.patch.951e8a51507e@nixpkgs.nixlore.dev>
In-Reply-To: <83174@nixpkgs.nixlore.dev>
References: <83174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83174/commits/951e8a51507e54c3c69b7f47c26a7faa9c8265b6
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/nerdfonts.xml | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 doc/builders/packages/nerdfonts.xml

diff --git a/doc/builders/packages/nerdfonts.xml b/doc/builders/packages/nerdfonts.xml
new file mode 100644
index 000000000000..0c198ee30db8
--- /dev/null
+++ b/doc/builders/packages/nerdfonts.xml
@@ -0,0 +1,16 @@
+<section xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xml:id="sec-nerdfonts">
+ <title>Nerd Fonts</title>
+
+ <para>
+  Nerd Fonts can be built to install the patched fonts from the repository:
+<programlisting>super.nerdfonts.override {
+  fonts = [ "FiraMono" "Hermit" ];
+};</programlisting>
+  or patch existing fonts given their derivation
+<programlisting>super.nerdfonts.override {
+  patchFontDrvs = [ hermit ibm-plex ];
+};</programlisting>
+ </para>
+</section>
