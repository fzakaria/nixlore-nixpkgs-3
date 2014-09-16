From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init list helper
Date: Tue, 16 Sep 2014 16:06:53 +0000
Message-ID: <4119.patch.2bbd01485a73@nixpkgs.nixlore.dev>
In-Reply-To: <4119@nixpkgs.nixlore.dev>
References: <4119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4119/commits/2bbd01485a73b0b23da77efa46212d1f833b5efb
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/lists.nix b/lib/lists.nix
index 4b5f04a67585..af70faacbcd7 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -209,6 +209,10 @@ in rec {
     assert list != []; elemAt list (dec (length list));
 
 
+  # Return all elements but the last
+  init = list: assert list != []; take (length list - 1) list;
+
+
   # Zip two lists together.
   zipTwoLists = xs: ys:
     let
