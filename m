From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/generators: abort on pattern match failure
Date: Wed, 03 Jan 2018 22:13:34 +0000
Message-ID: <33398.patch.e132da98f2a5@nixpkgs.nixlore.dev>
In-Reply-To: <33398@nixpkgs.nixlore.dev>
References: <33398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33398/commits/e132da98f2a5cb1f1c29b5534c82c7130e230e20
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index b27ab485f41e..f207033c9554 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -130,6 +130,6 @@ rec {
               (name: value:
                 "${toPretty args name} = ${toPretty args value};") v)
         + " }"
-    else "toPretty: should never happen (v = ${v})";
+    else abort "toPretty: should never happen (v = ${v})";
 
 }
