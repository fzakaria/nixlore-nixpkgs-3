From: "Matthias Herrmann" <matthias.mh.herrmann@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyload: add send2trash as dep
Date: Sat, 26 Nov 2016 15:23:02 +0000
Message-ID: <20733.patch.8ee4a1fd65e7@nixpkgs.nixlore.dev>
In-Reply-To: <20733@nixpkgs.nixlore.dev>
References: <20733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20733/commits/8ee4a1fd65e78ea82fde096ea8fd510224cecf8b
X-GitHub-Login: 2chilled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this pyload is able to move compressed files into trash after unpacking them
---
 pkgs/applications/networking/pyload/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/pyload/default.nix b/pkgs/applications/networking/pyload/default.nix
index 9be45e126a12..f8cd1ab1d00b 100644
--- a/pkgs/applications/networking/pyload/default.nix
+++ b/pkgs/applications/networking/pyload/default.nix
@@ -6,8 +6,8 @@ pythonPackages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "pyload";
     repo = "pyload";
-    rev = "03f3ad9e39da2b9a378987693c4a69720e4084c7";
-    sha256 = "0fgsz6yzxrlq3qvsyxsyzgmy4za35v1xh3i4drhispk9zb5jm1xx";
+    rev = "721ea9f089217b9cb0f2799c051116421faac081";
+    sha256 = "1ad4r9slx1wgvd2fs4plfbpzi4i2l2bk0lybzsb2ncgh59m87h54";
   };
 
   patches =
@@ -29,7 +29,7 @@ pythonPackages.buildPythonApplication rec {
 
   propagatedBuildInputs = with pythonPackages; [
     pycurl jinja2 beaker thrift simplejson pycrypto feedparser tkinter
-    beautifulsoup
+    beautifulsoup send2trash
   ];
 
   #remove this once the PR patches above are merged. Needed because githubs diff endpoint
