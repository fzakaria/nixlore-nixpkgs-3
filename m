From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/39] buildPythonPackage: fix do_conflict.py on python 3
Date: Tue, 17 Nov 2015 10:53:27 +0000
Message-ID: <11086.patch.1029db9024a5@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086/commits/1029db9024a501b6653d3ddaf4007f5497820d35
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/generic/do_conflict.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/generic/do_conflict.py b/pkgs/development/python-modules/generic/do_conflict.py
index 412c15eac4b5..092bba4df237 100644
--- a/pkgs/development/python-modules/generic/do_conflict.py
+++ b/pkgs/development/python-modules/generic/do_conflict.py
@@ -13,7 +13,7 @@ for f in sys.path:
             packages[req.project_name].append(req)
 
 
-for name, duplicates in packages.iteritems():
+for name, duplicates in packages.items():
     if len(duplicates) > 1:
         do_abort = True
         print("Found duplicated packages in closure for dependency '{}': ".format(name))
