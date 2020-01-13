From: "Pass Automated Testing Suite" <Pass-Automated-Testing-Suite@zx2c4.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable further pass tests that end up relying on gpg-agent on Darwin
Date: Mon, 13 Jan 2020 17:42:02 +0000
Message-ID: <77634.patch.669318bd0268@nixpkgs.nixlore.dev>
In-Reply-To: <77634@nixpkgs.nixlore.dev>
References: <77634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77634/commits/669318bd0268d56636df95db2692e8f27510840e
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #58975
---
 pkgs/tools/security/pass/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index 5d0e94bc803e..54a8f4de7d7b 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -111,6 +111,12 @@ let
     '' + stdenv.lib.optionalString stdenv.isDarwin ''
       # 'pass edit' uses hdid, which is not available from the sandbox.
       rm -f tests/t0200-edit-tests.sh
+      rm -f tests/t0010-generate-tests.sh
+      rm -f tests/t0020-show-tests.sh
+      rm -f tests/t0050-mv-tests.sh
+      rm -f tests/t0100-insert-tests.sh
+      rm -f tests/t0300-reencryption.sh
+      rm -f tests/t0400-grep.sh
     '';
 
     doCheck = false;
