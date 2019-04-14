From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix build failure on Python versions older the 3.3
Date: Sun, 14 Apr 2019 11:35:06 +0000
Message-ID: <59466.patch.984a3567aa11@nixpkgs.nixlore.dev>
In-Reply-To: <59466@nixpkgs.nixlore.dev>
References: <59466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59466/commits/984a3567aa11ab8e1e689e3ae4ef999134fd0eef
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/humanfriendly/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/humanfriendly/default.nix b/pkgs/development/python-modules/humanfriendly/default.nix
index 0c4e72e4adc8..818e99fb0db4 100644
--- a/pkgs/development/python-modules/humanfriendly/default.nix
+++ b/pkgs/development/python-modules/humanfriendly/default.nix
@@ -1,6 +1,8 @@
 { stdenv
+, pythonOlder
 , buildPythonPackage
 , fetchPypi
+, monotonic
 }:
 
 buildPythonPackage rec {
@@ -12,6 +14,8 @@ buildPythonPackage rec {
     sha256 = "33ee8ceb63f1db61cce8b5c800c531e1a61023ac5488ccde2ba574a85be00a85";
   };
 
+  propagatedBuildInputs = [] ++ lib.optional (pythonOlder "3.3") monotonic;
+
   # humanfriendly tests depends on coloredlogs which itself depends on
   # humanfriendly. This lead to infinite recursion when trying to
   # build this package so we have to disable the test suite :(
