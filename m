From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python37Packages.textacy: fixed missing mwparserfromhell dependency
Date: Thu, 18 Jul 2019 12:35:24 +0000
Message-ID: <65022.patch.291270cfd158@nixpkgs.nixlore.dev>
In-Reply-To: <65022@nixpkgs.nixlore.dev>
References: <65022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65022/commits/291270cfd15834555aab22db525a6fb00f1b898b
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textacy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/textacy/default.nix b/pkgs/development/python-modules/textacy/default.nix
index d0c499b24a3c..2b485d9c1aa3 100644
--- a/pkgs/development/python-modules/textacy/default.nix
+++ b/pkgs/development/python-modules/textacy/default.nix
@@ -19,6 +19,7 @@
 , spacy
 , tqdm
 , unidecode
+, mwparserfromhell
 }:
 
 buildPythonPackage rec {
@@ -50,6 +51,7 @@ buildPythonPackage rec {
     spacy
     tqdm
     unidecode
+    mwparserfromhell
   ];
 
   postPatch = ''
