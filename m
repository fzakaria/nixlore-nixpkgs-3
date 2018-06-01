From: "goibhniu" <cillian.deroiste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkchecker: use the default requests package
Date: Fri, 01 Jun 2018 15:02:31 +0000
Message-ID: <41362.patch.8df34ab1cd9d@nixpkgs.nixlore.dev>
In-Reply-To: <41362@nixpkgs.nixlore.dev>
References: <41362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41362/commits/8df34ab1cd9d102cc5e51f30c328c373d4c06f17
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes SSL issues.
---
 pkgs/tools/networking/linkchecker/default.nix | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
index 6e41de8999b9..320152505085 100644
--- a/pkgs/tools/networking/linkchecker/default.nix
+++ b/pkgs/tools/networking/linkchecker/default.nix
@@ -1,19 +1,5 @@
 { stdenv, lib, fetchFromGitHub, fetchpatch, python2, gettext }:
-let
-  # pin requests version until next release.
-  # see: https://github.com/linkcheck/linkchecker/issues/76
-  python2Packages = (python2.override {
-    packageOverrides = self: super: {   
-      requests = super.requests.overridePythonAttrs(oldAttrs: rec {
-        version = "2.14.2";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "0lyi82a0ijs1m7k9w1mqwbmq1qjsac35fazx7xqyh8ws76xanx52";
-        };
-      });
-    };
-  }).pkgs;
-in
+
 python2Packages.buildPythonApplication rec {
   pname = "LinkChecker";
   version = "9.3.1";
