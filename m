From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfposter: fix compatibility with pypdf >= 7
Date: Sat, 02 Jan 2027 16:07:42 +0000
Message-ID: <610668.patch.462e5ce486e9@nixpkgs.nixlore.dev>
In-Reply-To: <610668@nixpkgs.nixlore.dev>
References: <610668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610668/commits/462e5ce486e9a0c71423a39b0f6e323ed6a9d6b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89cbf57e10f4b697c226c1c4b09ce28fcc506057)
---
 pkgs/by-name/pd/pdfposter/0001-pypdf7.patch | 19 +++++++++++++++++++
 pkgs/by-name/pd/pdfposter/package.nix       |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdfposter/0001-pypdf7.patch

diff --git a/pkgs/by-name/pd/pdfposter/0001-pypdf7.patch b/pkgs/by-name/pd/pdfposter/0001-pypdf7.patch
new file mode 100644
index 000000000000..35ee86356566
--- /dev/null
+++ b/pkgs/by-name/pd/pdfposter/0001-pypdf7.patch
@@ -0,0 +1,19 @@
+ pdfposter/__init__.py | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/pdfposter/__init__.py b/pdfposter/__init__.py
+index b4cccc9..6c1ae69 100644
+--- a/pdfposter/__init__.py
++++ b/pdfposter/__init__.py
+@@ -260,6 +260,11 @@ def posterize(outpdf, page, mediabox, posterbox, scale, use_ArtBox=False):
+                    inbox['width'], inbox['height'])
+     ncols, nrows, scale, rotate = decide_num_pages(inbox, mediabox,
+                                                    posterbox, scale)
++    # attach the page to a Writer as required by pypdf >= 7.0.0
++    writer = PdfWriter()
++    writer.add_page(page)
++    page = writer.pages[0]
++    
+     mediabox = mediabox.copy()
+     page.scale_by(scale)
+     if rotate:
diff --git a/pkgs/by-name/pd/pdfposter/package.nix b/pkgs/by-name/pd/pdfposter/package.nix
index d710f848c068..fd86740d0ef3 100644
--- a/pkgs/by-name/pd/pdfposter/package.nix
+++ b/pkgs/by-name/pd/pdfposter/package.nix
@@ -17,6 +17,7 @@ python3Packages.buildPythonApplication rec {
     inherit version;
     hash = "sha256-Y5gUrHI470vsORETxkpf3WH5YXgdIeTZvSb3v/UgD24=";
   };
+  patches = [ ./0001-pypdf7.patch ];
 
   pythonImportsCheck = [
     "pdfposter"
