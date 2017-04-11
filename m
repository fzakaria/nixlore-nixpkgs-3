From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/trivial.nix: add type for fix
Date: Tue, 11 Apr 2017 23:47:32 +0000
Message-ID: <24835.patch.46a36d82eea3@nixpkgs.nixlore.dev>
In-Reply-To: <24835@nixpkgs.nixlore.dev>
References: <24835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24835/commits/46a36d82eea3679176d77399cc292e5877eea50a
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 735aa55e0dce..cc9665a61316 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -56,6 +56,8 @@ rec {
   #     nix-repl> fix f
   #     { bar = "bar"; foo = "foo"; foobar = "foobar"; }
   #
+  #  Type: fix :: (a -> a) -> a
+  #
   # See https://en.wikipedia.org/wiki/Fixed-point_combinator for further
   # details.
   fix = f: let x = f x; in x;
