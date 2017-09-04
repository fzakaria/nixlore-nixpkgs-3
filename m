From: "catern" <catern@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offlineimap: add Kerberos support
Date: Mon, 04 Sep 2017 19:56:37 +0000
Message-ID: <28993.patch.b5eb923bc7f6@nixpkgs.nixlore.dev>
In-Reply-To: <28993@nixpkgs.nixlore.dev>
References: <28993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28993/commits/b5eb923bc7f63dc198d52823bdb307c92780a2a7
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/offlineimap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/offlineimap/default.nix b/pkgs/tools/networking/offlineimap/default.nix
index 8cf144140fad..4a4359551fa0 100644
--- a/pkgs/tools/networking/offlineimap/default.nix
+++ b/pkgs/tools/networking/offlineimap/default.nix
@@ -21,7 +21,7 @@ pythonPackages.buildPythonApplication rec {
   doCheck = false;
 
   nativeBuildInputs = [ asciidoc libxml2 libxslt docbook_xml_xslt ];
-  propagatedBuildInputs = [ pythonPackages.six ];
+  propagatedBuildInputs = [ pythonPackages.six pythonPackages.kerberos ];
 
   postInstall = ''
     make -C docs man
