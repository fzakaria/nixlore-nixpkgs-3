From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] lib: Add monoidal fold
Date: Thu, 29 Nov 2018 06:14:18 +0000
Message-ID: <51213.patch.e48d89a3f298@nixpkgs.nixlore.dev>
In-Reply-To: <51213@nixpkgs.nixlore.dev>
References: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213/commits/e48d89a3f298dcb86db64a70bffe47c11d09bacb
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/monoid.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/monoid.nix b/lib/monoid.nix
index 88be268bdc6f..cb1d499fe70a 100644
--- a/lib/monoid.nix
+++ b/lib/monoid.nix
@@ -14,4 +14,8 @@
     append = lib.trivial.mergeAttrs;
   };
 
+  # Monoidally left-fold a list. The monoid's `append` and `identity` become the
+  # other arguments besides the list to the `foldl`.
+  fold = { identity, append, ... }: lib.foldl append identity;
+
 }
