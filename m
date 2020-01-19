From: "Matt Layher" <mdlayher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/corerad: update test for new configuration
Date: Sun, 19 Jan 2020 16:30:44 +0000
Message-ID: <78034.patch.c9940e391566@nixpkgs.nixlore.dev>
In-Reply-To: <78034@nixpkgs.nixlore.dev>
References: <78034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78034/commits/c9940e3915669ae6d8826358ce5b89293356cb91
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/corerad.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/corerad.nix b/nixos/tests/corerad.nix
index 68b698857b4e..950c9abc8994 100644
--- a/nixos/tests/corerad.nix
+++ b/nixos/tests/corerad.nix
@@ -18,8 +18,7 @@ import ./make-test-python.nix (
               [[interfaces]]
               name = "eth1"
               send_advertisements = true
-                [[interfaces.plugins]]
-                name = "prefix"
+                [[interfaces.prefix]]
                 prefix = "::/64"
             '';
           };
