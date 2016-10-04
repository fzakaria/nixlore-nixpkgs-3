From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searx: fix pyopenssl version
Date: Tue, 04 Oct 2016 11:26:21 +0000
Message-ID: <19218.patch.23913912c387@nixpkgs.nixlore.dev>
In-Reply-To: <19218@nixpkgs.nixlore.dev>
References: <19218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19218/commits/23913912c387607d74e473b7a67ee85c78676e99
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove the old postPatch substitutions (the patch does those).
---
 pkgs/development/python-modules/searx.patch | 3 ++-
 pkgs/top-level/python-packages.nix          | 5 -----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/searx.patch b/pkgs/development/python-modules/searx.patch
index 6cd25babb332..1fd7dcbde6d4 100644
--- a/pkgs/development/python-modules/searx.patch
+++ b/pkgs/development/python-modules/searx.patch
@@ -16,7 +16,8 @@ index 0d2f61b..46481b3 100644
  pyasn1-modules==0.0.8
 -pygments==2.1.3
 +pygments==2.*
- pyopenssl==0.15.1
+-pyopenssl==0.15.1
++pyopenssl==16.*
 -python-dateutil==2.5.3
 +python-dateutil==2.*
 -pyyaml==3.11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07456c0f68bd..8f2737f6c93b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27685,11 +27685,6 @@ in modules // {
     };
 
     patches = [ ../development/python-modules/searx.patch ];
-    postPatch = ''
-      substituteInPlace requirements.txt \
-        --replace 'certifi==2015.11.20.1' 'certifi==2016.2.28' \
-        --replace 'pyopenssl==0.15.1' 'pyopenssl==16.0.0'
-    '';
 
     propagatedBuildInputs = with self; [
       pyyaml lxml_3_5 grequests flaskbabel flask requests2
