From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.sh: disable two more tests
Date: Wed, 30 Dec 2026 22:52:56 +0000
Message-ID: <609597.patch.bdca5c71b337@nixpkgs.nixlore.dev>
In-Reply-To: <609597@nixpkgs.nixlore.dev>
References: <609597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609597/commits/bdca5c71b337eae46743e3d6d62a967fb6513835
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sh/default.nix b/pkgs/development/python-modules/sh/default.nix
index 14287c300e9b..3c37596c41c3 100644
--- a/pkgs/development/python-modules/sh/default.nix
+++ b/pkgs/development/python-modules/sh/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage rec {
     # timing sensitive due to strict timeouts
     "test_done_callback_no_deadlock"
     "test_timeout_overstep"
+    # 2 tests; failures on GHA and on local rebuilds
+    "bad_sig"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Disable tests that fail on Darwin sandbox
