From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] pythonPackages.arxiv2bib: init at 1.0.8
Date: Sun, 17 Dec 2017 14:34:44 +0000
Message-ID: <32760.patch.c83316e28e08@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/c83316e28e0853120d08aa08b82710579fbd57ec
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arxiv2bib/default.nix      | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/arxiv2bib/default.nix

diff --git a/pkgs/development/python-modules/arxiv2bib/default.nix b/pkgs/development/python-modules/arxiv2bib/default.nix
new file mode 100644
index 000000000000..5593428e729e
--- /dev/null
+++ b/pkgs/development/python-modules/arxiv2bib/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage , fetchPypi , python , stdenv }:
+
+buildPythonPackage rec {
+  pname = "arxiv2bib";
+  version = "1.0.8";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1a27nrlcj283spgs9y07rgpwcihgkd5rclh16na6bnm4ibnhhxhk";
+  };
+
+  meta = {
+    homepage    = "http://nathangrigg.github.io/arxiv2bib";
+    description = "Get arXiv.org metadata in BibTeX format";
+    license     = stdenv.lib.licenses.bsd;
+    maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
+    platforms   = stdenv.lib.platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a55de9262858..3eb211a463a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -593,6 +593,8 @@ in {
 
   arrow = callPackage ../development/python-modules/arrow { };
 
+  arxiv2bib = callPackage ../development/python-modules/arxiv2bib { };
+
   async = buildPythonPackage rec {
     name = "async-0.6.1";
     disabled = isPy3k;
