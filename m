From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyopenssl: Disable flaky test_wantWriteError test.
Date: Tue, 13 Nov 2018 02:40:18 +0000
Message-ID: <50294.patch.04f8732b77d0@nixpkgs.nixlore.dev>
In-Reply-To: <50294@nixpkgs.nixlore.dev>
References: <50294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50294/commits/04f8732b77d094539a044ca28d1e75c4535ae727
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See added comment for details.
---
 pkgs/development/python-modules/pyopenssl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index d6b966b6df3c..a8b94531419e 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -37,6 +37,8 @@ let
     # These tests, we disable always.
     "test_set_default_verify_paths"
     "test_fallback_default_verify_paths"
+    # https://github.com/pyca/pyopenssl/issues/768
+    "test_wantWriteError"
   ] ++ (optionals (hasPrefix "libressl" openssl.meta.name) failingLibresslTests);
 
   # Compose the final string expression, including the "-k" and the single quotes.
