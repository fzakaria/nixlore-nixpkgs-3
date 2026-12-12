From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: enable `NB_DISABLE_UPDATE_SETTINGS`
Date: Sat, 12 Dec 2026 17:23:44 +0000
Message-ID: <601431.patch.60450bceafaa@nixpkgs.nixlore.dev>
In-Reply-To: <601431@nixpkgs.nixlore.dev>
References: <601431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601431/commits/60450bceafaa6e123b9b6e19486e37b30ba6151b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 95d15f0bab33..2aca3482d61b 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -148,6 +148,10 @@ buildGoModule (finalAttrs: {
     "-X main.builtBy=nix"
   ];
 
+  env = {
+    NB_DISABLE_UPDATE_SETTINGS = true;
+  };
+
   # needs network access
   doCheck = false;
 
