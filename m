From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] make script a bit more portable
Date: Thu, 25 May 2017 22:08:41 +0000
Message-ID: <26105.patch.098d280dbebc@nixpkgs.nixlore.dev>
In-Reply-To: <26105@nixpkgs.nixlore.dev>
References: <26105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26105/commits/098d280dbebc4d87c1800aae2bb296dbc181c1b0
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/nix-guix-correlate.py | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/nix-guix-correlate.py b/maintainers/scripts/nix-guix-correlate.py
index 7184e4c61f88..450c12f64006 100644
--- a/maintainers/scripts/nix-guix-correlate.py
+++ b/maintainers/scripts/nix-guix-correlate.py
@@ -1,4 +1,4 @@
-#!/usr/bin/python
+#!/usr/bin/env python
 
 '''
 A simple script to correlate the JSON package data from Nix and Guix and
@@ -19,7 +19,7 @@ if res.status != 200:
 guixdata = res.read()
 
 '''
-## in case the data is cached
+## in case the data is cached -- TODO
 guixjsonfilename = '/tmp/packages-guix.json'
 guixfile = open(guixjsonfilename, 'rb')
 guixdata = guixfile.read()
@@ -45,7 +45,7 @@ nixbuffer = StringIO.StringIO(res.read())
 nixdata = gzip.GzipFile(fileobj=nixbuffer).read()
 
 '''
-## in case the data is cached
+## in case the data is cached -- TODO
 nixjsonfilename = '/tmp/packages.json'
 nixfile = open(nixjsonfilename, 'rb')
 nixdata = nixfile.read()
