From: "Thilo Billerbeck" <thilo.billerbeck@officerent.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] removed unnecessary curl options from test
Date: Mon, 13 Jan 2020 19:55:05 +0000
Message-ID: <77639.patch.45c2a9890bde@nixpkgs.nixlore.dev>
In-Reply-To: <77639@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639/commits/45c2a9890bde0bc68f6881788b6f0226a410867e
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index e879b09d29d7..db36ab04bf6f 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -182,7 +182,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : with lib; {
     gitlab.succeed("test -s /tmp/archive.tar.gz")
     gitlab.succeed("test -s /tmp/archive.tar.bz2")
     gitlab.succeed(
-        "curl -H @/tmp/headers http://gitlab:4567"
+        "curl http://gitlab:4567"
     )
   '';
 })
