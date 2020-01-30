From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] nixos/mastodon: set random seed for package tests
Date: Thu, 30 Jan 2020 05:17:37 +0000
Message-ID: <78810.patch.b2947f531f80@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/b2947f531f806dd474813badec3c2582ad673eb4
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mastodon/package-tests.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/mastodon/package-tests.nix b/nixos/tests/mastodon/package-tests.nix
index ffcb11378d1b..c29d5ecdd7da 100644
--- a/nixos/tests/mastodon/package-tests.nix
+++ b/nixos/tests/mastodon/package-tests.nix
@@ -69,7 +69,9 @@ import ../make-test-python.nix ({ pkgs, ...} :
     machine.succeed(su("cd mastodon; rails assets:precompile"))
     machine.succeed(su("cd mastodon; rails db:environment:set"))
     machine.succeed(su("cd mastodon; rails db:schema:load"))
-    machine.log(machine.succeed(su("cd mastodon; rspec --no-color")))  # Ruby tests.
+    machine.log(
+        machine.succeed(su("cd mastodon; rspec --seed 12345 --no-color"))
+    )  # Ruby tests.
     machine.log(machine.succeed(su("cd mastodon; yarn run jest")))  # Javascript tests.
   '';
 })
