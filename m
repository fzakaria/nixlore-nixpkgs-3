From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/38] Add the boot test to release-small.nix
Date: Mon, 05 Feb 2018 19:08:59 +0000
Message-ID: <34636.patch.0867f303bd6b@nixpkgs.nixlore.dev>
In-Reply-To: <34636@nixpkgs.nixlore.dev>
References: <34636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636/commits/0867f303bd6be96fef187c4c20424f2290ef9082
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-small.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 2b532c70763f..4bfb9a423f7d 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -50,6 +50,10 @@ in rec {
           separateBoot
           simple;
       };
+      boot = {
+        inherit (nixos'.tests.boot)
+          biosCdrom;
+      };
     };
   };
 
