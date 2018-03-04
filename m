From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] Add the boot test to release-small.nix
Date: Sun, 04 Mar 2018 14:14:28 +0000
Message-ID: <36293.patch.0867f303bd6b@nixpkgs.nixlore.dev>
In-Reply-To: <36293@nixpkgs.nixlore.dev>
References: <36293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36293/commits/0867f303bd6be96fef187c4c20424f2290ef9082
X-GitHub-Login: sjau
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
 
