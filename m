From: "nschoe" <nschoe@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] module/xss-lock: add package to systemPackages when the module is enabled
Date: Tue, 14 Apr 2020 07:44:59 +0000
Message-ID: <85202.patch.20ac8f3562f6@nixpkgs.nixlore.dev>
In-Reply-To: <85202@nixpkgs.nixlore.dev>
References: <85202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85202/commits/20ac8f3562f6348564217cf71c5fd7393784c9c6
X-GitHub-Login: nschoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xss-lock.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/xss-lock.nix b/nixos/modules/programs/xss-lock.nix
index a7ad9b89db4d..d6287b32a416 100644
--- a/nixos/modules/programs/xss-lock.nix
+++ b/nixos/modules/programs/xss-lock.nix
@@ -40,5 +40,7 @@ in
             cfg.lockerCommand
         ]);
     };
+
+    environment.systemPackages = [ pkgs.xss-lock ];
   };
 }
