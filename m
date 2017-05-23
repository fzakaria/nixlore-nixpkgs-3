From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cross tests and stdenv: armv5te*l* of sheevaplug explicit
Date: Tue, 23 May 2017 22:20:14 +0000
Message-ID: <26037.patch.c66ff8ec3ce3@nixpkgs.nixlore.dev>
In-Reply-To: <26037@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037/commits/c66ff8ec3ce37a01659294efc36c4ab5e3036462
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "l" suffix presumably indicates it is little-endian, which it
is.
---
 lib/systems/examples.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index da9b95a6454d..3ffaf393435e 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -10,9 +10,9 @@ rec {
   #
 
   sheevaplug = rec {
-    config = "armv5te-unknown-linux-gnueabi";
+    config = "armv5tel-unknown-linux-gnueabi";
     bigEndian = false;
-    arch = "armv5te";
+    arch = "armv5tel";
     float = "soft";
     withTLS = true;
     libc = "glibc";
