From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove duplicate test in tiddlywiki
Date: Mon, 02 Dec 2019 23:26:11 +0000
Message-ID: <74866.patch.c0d5332ab394@nixpkgs.nixlore.dev>
In-Reply-To: <74866@nixpkgs.nixlore.dev>
References: <74866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74866/commits/c0d5332ab394977f12ce6aeb397a9dd48f877f78
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/tiddlywiki.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/tiddlywiki.nix b/nixos/tests/tiddlywiki.nix
index 00b8c9862ac5..cf45578b0f98 100644
--- a/nixos/tests/tiddlywiki.nix
+++ b/nixos/tests/tiddlywiki.nix
@@ -44,10 +44,7 @@ import ./make-test-python.nix ({ ... }: {
           configured.succeed(
               "curl --fail -o /dev/null 127.0.0.1:3000 --user somelogin:somesecret"
           )
-
-      with subtest("configured with different wikifolder"):
-          configured.succeed("test -f /var/lib/tiddlywiki/tiddlywiki.info")
-
+      
       with subtest("restart preserves changes"):
           # given running wiki
           default.wait_for_unit("tiddlywiki.service")
