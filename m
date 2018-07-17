From: "Patrick Elliott" <patrick.d.elliott@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Override for scuttlebot
Date: Tue, 17 Jul 2018 12:55:37 +0000
Message-ID: <43661.patch.86b9466b8633@nixpkgs.nixlore.dev>
In-Reply-To: <43661@nixpkgs.nixlore.dev>
References: <43661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43661/commits/86b9466b863310e0f497691411a7b9f45fecd21c
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default-v6.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/node-packages/default-v6.nix b/pkgs/development/node-packages/default-v6.nix
index 878672d32e20..6d280b5b805d 100644
--- a/pkgs/development/node-packages/default-v6.nix
+++ b/pkgs/development/node-packages/default-v6.nix
@@ -20,4 +20,8 @@ nodePackages // {
       done
     '';
   };
+
+  scuttlebot = nodePackages.scuttlebot.override (oldAttrs: {
+    buildInputs = oldAttrs.buildInputs ++ [ pkgs.automake pkgs.autoconf nodePackages.node-gyp-build ];
+  });
 }
