From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-mdinclude: fix inline html test
Date: Mon, 28 Dec 2026 13:52:46 +0000
Message-ID: <608496.patch.f78d0bd0f7d7@nixpkgs.nixlore.dev>
In-Reply-To: <608496@nixpkgs.nixlore.dev>
References: <608496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608496/commits/f78d0bd0f7d7dcfcf4b0de8ecce3b2f1b0970ae4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ec49dbceb3608dbaa37883226db703662e4bb290)
---
 .../sphinx-mdinclude/default.nix               |  5 +++++
 .../sphinx-mdinclude/fix-inline-html.patch     | 18 ++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-mdinclude/fix-inline-html.patch

diff --git a/pkgs/development/python-modules/sphinx-mdinclude/default.nix b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
index 7605da0975ce..ff9dc0779bb8 100644
--- a/pkgs/development/python-modules/sphinx-mdinclude/default.nix
+++ b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
@@ -27,6 +27,11 @@ buildPythonPackage rec {
     hash = "sha256-RHRi6Cy4vmFASiIEIn+SB2nrkj0vV2COMyXzu4goa0w=";
   };
 
+  patches = [
+    # https://github.com/omnilib/sphinx-mdinclude/pull/93
+    ./fix-inline-html.patch
+  ];
+
   nativeBuildInputs = [ flit-core ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/sphinx-mdinclude/fix-inline-html.patch b/pkgs/development/python-modules/sphinx-mdinclude/fix-inline-html.patch
new file mode 100644
index 000000000000..287f7e2babc3
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-mdinclude/fix-inline-html.patch
@@ -0,0 +1,18 @@
+diff --git i/sphinx_mdinclude/parse.py w/sphinx_mdinclude/parse.py
+index cffe38f..e9ec7d6 100644
+--- i/sphinx_mdinclude/parse.py
++++ w/sphinx_mdinclude/parse.py
+@@ -95,3 +95,13 @@ def parse_eol_literal_marker(self, m: Match[str], state: InlineState) -> int:
+         state.append_token({"type": "eol_literal_marker", "raw": marker})
+         # $ does not count '\n'
+         return m.end() + 1
++
++    def parse_inline_html(self, m: Match[str], state: InlineState) -> int:
++        end_pos = m.end()
++        html = m.group(0)
++        state.append_token({"type": "inline_html", "raw": html})
++        if html.startswith(("<a ", "<a>", "<A ", "<A>")):
++            state.in_link = True
++        elif html.startswith(("</a ", "</a>", "</A ", "</A>")):
++            state.in_link = False
++        return end_pos
