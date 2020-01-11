From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.caldav: checkInputs
Date: Sat, 11 Jan 2020 06:10:23 +0000
Message-ID: <77493.patch.11cb9ee61e50@nixpkgs.nixlore.dev>
In-Reply-To: <77493@nixpkgs.nixlore.dev>
References: <77493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77493/commits/11cb9ee61e507ca32b1dc421185e415f63321c98
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caldav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index fcefff003998..dc635875bd81 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -5,8 +5,8 @@ buildPythonPackage rec {
   pname = "caldav";
   version = "0.6.2";
 
-  propagatedBuildInputs = [ tzlocal requests vobject lxml nose ];
-  checkInputs = [ xandikos ];
+  propagatedBuildInputs = [ requests vobject lxml ];
+  checkInputs = [ xandikos tzlocal nose ];
 
   src = fetchPypi {
     inherit pname version;
