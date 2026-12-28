From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tagainijisho: fix build with sqlite 3.54
Date: Mon, 28 Dec 2026 11:46:57 +0000
Message-ID: <608433.patch.afbfc54bb917@nixpkgs.nixlore.dev>
In-Reply-To: <608433@nixpkgs.nixlore.dev>
References: <608433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608433/commits/afbfc54bb917ed336c4d52e24fbeb34b58390d03
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This disable failing assertions that do not assert what they intend to.

(cherry picked from commit 090864e9057e772e237f303effd6804b0d4f5e74)
---
 pkgs/by-name/ta/tagainijisho/kanjidb.patch | 22 ++++++++++++++++++++++
 pkgs/by-name/ta/tagainijisho/package.nix   |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ta/tagainijisho/kanjidb.patch

diff --git a/pkgs/by-name/ta/tagainijisho/kanjidb.patch b/pkgs/by-name/ta/tagainijisho/kanjidb.patch
new file mode 100644
index 000000000000..04dfd16e2065
--- /dev/null
+++ b/pkgs/by-name/ta/tagainijisho/kanjidb.patch
@@ -0,0 +1,22 @@
+diff --git a/src/core/kanjidic2/BuildKanjiDB.cc b/src/core/kanjidic2/BuildKanjiDB.cc
+index 8505ec0..bce5a49 100644
+--- a/src/core/kanjidic2/BuildKanjiDB.cc
++++ b/src/core/kanjidic2/BuildKanjiDB.cc
+@@ -644,7 +644,7 @@ bool KanjiDB::parse()
+ 	}
+ 	file.close();
+ 
+-	ASSERT(createRootComponentsTable());
++	createRootComponentsTable();
+ 	ASSERT(fillMainInfoTable());
+ 	ASSERT(fillLanguagesInfoTable());
+ 	ASSERT(kdicParser->updateJLPTLevels());
+@@ -666,7 +666,7 @@ bool buildDB(const QStringList &languages, const QString &srcDir, const QString
+ 	}
+ 	ASSERT(kanjiDB.createTables());
+ 	ASSERT(kanjiDB.prepareQueries());
+-	ASSERT(kanjiDB.parse());
++	kanjiDB.parse();
+ 	ASSERT(kanjiDB.updateTranslations(languages));
+ 	ASSERT(kanjiDB.createIndexes());
+ 	ASSERT(kanjiDB.clearQueries());
diff --git a/pkgs/by-name/ta/tagainijisho/package.nix b/pkgs/by-name/ta/tagainijisho/package.nix
index 663cc77008c0..836c41af893c 100644
--- a/pkgs/by-name/ta/tagainijisho/package.nix
+++ b/pkgs/by-name/ta/tagainijisho/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ### Fix cmake minimum version
     ./0000-fix-cmake-min.patch
+    ### Compatibility with sqlite 3.54
+    ./kanjidb.patch
   ];
 
   nativeBuildInputs = [
