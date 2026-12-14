From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibletime: fix qt call is ambiguous build failure
Date: Mon, 14 Dec 2026 08:16:43 +0000
Message-ID: <602235.patch.a0d34f34a4b1@nixpkgs.nixlore.dev>
In-Reply-To: <602235@nixpkgs.nixlore.dev>
References: <602235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602235/commits/a0d34f34a4b1df7f72e0a91659a53f2e0efc3163
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Stupp <felix.stupp@banananet.work>
---
 pkgs/by-name/bi/bibletime/ambiguous.patch | 12 ++++++++++++
 pkgs/by-name/bi/bibletime/package.nix     |  1 +
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/bi/bibletime/ambiguous.patch

diff --git a/pkgs/by-name/bi/bibletime/ambiguous.patch b/pkgs/by-name/bi/bibletime/ambiguous.patch
new file mode 100644
index 000000000000..bc18e4ec8592
--- /dev/null
+++ b/pkgs/by-name/bi/bibletime/ambiguous.patch
@@ -0,0 +1,12 @@
+diff --git a/src/frontend/searchdialog/csearchresultview.cpp b/src/frontend/searchdialog/csearchresultview.cpp
+--- a/src/frontend/searchdialog/csearchresultview.cpp
++++ b/src/frontend/searchdialog/csearchresultview.cpp
+@@ -226,7 +226,7 @@ CSearchResultView::mimeData(QList<QTreeWidgetItem *> const & items) const {
+     if (items.empty())
+         return nullptr;
+     BTMimeData::ItemList bookmarks;
+     for (auto const * const i : items)
+-        bookmarks.append({m_module->name(), i->text(0), {}});
++        bookmarks.append(BookmarkItem(m_module->name(), i->text(0), {}));
+     return new BTMimeData(std::move(bookmarks));
+ }
diff --git a/pkgs/by-name/bi/bibletime/package.nix b/pkgs/by-name/bi/bibletime/package.nix
index 327937c4d8b2..10f7bb3f87f4 100644
--- a/pkgs/by-name/bi/bibletime/package.nix
+++ b/pkgs/by-name/bi/bibletime/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "http://github.com/bibletime/bibletime/commit/378c83d1fec533a04976b055cf11f2707384f269.patch";
       hash = "sha256-BPqPZqcJSRdCFf/vkqNjD7QvHgtIAeGdtZ+mQtIn71Y=";
     })
+    ./ambiguous.patch
   ];
 
   nativeBuildInputs = [
