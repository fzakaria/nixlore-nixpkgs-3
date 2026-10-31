From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soju: Switch default message store to db
Date: Sat, 31 Oct 2026 11:48:15 +0000
Message-ID: <581381.patch.718d0c67e82d@nixpkgs.nixlore.dev>
In-Reply-To: <581381@nixpkgs.nixlore.dev>
References: <581381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581381/commits/718d0c67e82d529a928f633a1f8f294063f03a3c
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/soju.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
index d769514d51a1..fdbabfb8f9c5 100644
--- a/nixos/modules/services/networking/soju.nix
+++ b/nixos/modules/services/networking/soju.nix
@@ -88,7 +88,7 @@ in
         "fs"
         "memory"
       ];
-      default = "fs";
+      default = if versionAtLeast config.system.stateVersion "27.05" then "db" else "fs";
       description = "Set the storage backend for IRC messages.";
     };
 
