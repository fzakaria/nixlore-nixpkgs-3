From: "royneary" <christian@ulrich.earth>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pelican: markdown is needed at runtime
Date: Tue, 06 Nov 2018 00:12:47 +0000
Message-ID: <49810.patch.45788c27b6c1@nixpkgs.nixlore.dev>
In-Reply-To: <49810@nixpkgs.nixlore.dev>
References: <49810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49810/commits/45788c27b6c16772d8683551de1ff589fe86c6de
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without markdown at runtime pelican will ignore all markdown
articles/pages
---
 pkgs/development/python-modules/pelican/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
index 1ee93c753d80..ed3d7c6917b0 100644
--- a/pkgs/development/python-modules/pelican/default.nix
+++ b/pkgs/development/python-modules/pelican/default.nix
@@ -30,13 +30,12 @@ buildPythonPackage rec {
     git
     mock
     nose
-    markdown
     typogrify
   ];
 
   propagatedBuildInputs = [
     jinja2 pygments docutils pytz unidecode six dateutil feedgenerator
-    blinker pillow beautifulsoup4 markupsafe lxml
+    blinker pillow beautifulsoup4 markupsafe lxml markdown
   ];
 
   postPatch= ''
