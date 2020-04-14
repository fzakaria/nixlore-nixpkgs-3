From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/options: fix showOption example
Date: Tue, 14 Apr 2020 18:38:08 +0000
Message-ID: <85241.patch.964700da446e@nixpkgs.nixlore.dev>
In-Reply-To: <85241@nixpkgs.nixlore.dev>
References: <85241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85241/commits/964700da446e8c4cad2df265b9df2d4bd21d36f7
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index d5006365e54c..38f4f1329f21 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -191,7 +191,7 @@ rec {
 
      Example:
        (showOption ["foo" "bar" "baz"]) == "foo.bar.baz"
-       (showOption ["foo" "bar.baz" "tux"]) == "foo.\"bar.baz\".tux"
+       (showOption ["foo" "bar.baz" "tux"]) == "foo.bar.baz.tux"
 
      Placeholders will not be quoted as they are not actual values:
        (showOption ["foo" "*" "bar"]) == "foo.*.bar"
