From: "Valentin Heidelberger" <github@valentinsblog.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pynacl: fix tests
Date: Sun, 11 Feb 2018 15:13:45 +0000
Message-ID: <34847.patch.92d68b065604@nixpkgs.nixlore.dev>
In-Reply-To: <34847@nixpkgs.nixlore.dev>
References: <34847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34847/commits/92d68b0656043957dc131962a78d0d515788758b
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynacl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
index 249945b03583..c23a90c095b6 100644
--- a/pkgs/development/python-modules/pynacl/default.nix
+++ b/pkgs/development/python-modules/pynacl/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   };
 
   #remove deadline from tests, see https://github.com/pyca/pynacl/issues/370
-  prePatch = ''
+  preCheck = ''
     sed -i 's/deadline=1500, //' tests/test_pwhash.py
     sed -i 's/deadline=1500, //' tests/test_aead.py
   '';
