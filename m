From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc fixes
Date: Thu, 25 May 2017 22:08:43 +0000
Message-ID: <26105.patch.2313488eb526@nixpkgs.nixlore.dev>
In-Reply-To: <26105@nixpkgs.nixlore.dev>
References: <26105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26105/commits/2313488eb526c53d78a8fcceb1e7591ed5bf6257
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/nix-guix-correlate.py | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/scripts/nix-guix-correlate.py b/maintainers/scripts/nix-guix-correlate.py
index d936c16a2f00..e9f762e4c9c9 100644
--- a/maintainers/scripts/nix-guix-correlate.py
+++ b/maintainers/scripts/nix-guix-correlate.py
@@ -3,10 +3,13 @@
 '''
 A simple script to correlate the JSON package data from Nix and Guix and
 compare versions for packages that are the same in both.
+
+Written by Armijn Hemel -- same license as whatever nixpkgs uses
 '''
 
 import os, sys, json, httplib, gzip, StringIO
 
+## Guix exports all available packages as JSON
 ## https://www.gnu.org/software/guix/packages/packages.json
 httpcon = httplib.HTTPSConnection('www.gnu.org')
 httpcon.request('GET', '/software/guix/packages/packages.json')
@@ -32,6 +35,8 @@ except:
 	print >>sys.stderr, "Invalid GUIX JSON data"
 	sys.exit(1)
 
+## NixOS exports the available packages in the stable channel
+## (for example: 17.03) as JSON
 ## http://nixos.org/nixpkgs/packages.json.gz
 httpcon = httplib.HTTPConnection('nixos.org')
 httpcon.request('GET', '/nixpkgs/packages.json.gz')
