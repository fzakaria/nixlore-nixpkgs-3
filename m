From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixpkgs.overlays: Add note about nixpkgs.pkgs' treatment of other options
Date: Sat, 27 Oct 2018 13:05:56 +0000
Message-ID: <49256.patch.696a8bd2b575@nixpkgs.nixlore.dev>
In-Reply-To: <49256@nixpkgs.nixlore.dev>
References: <49256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49256/commits/696a8bd2b5750d5a0c67887cce0628f59dc26f9e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/nixpkgs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index ee85f8c7ab96..81556c419bd7 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -140,6 +140,9 @@ in
         If <code>nixpkgs.pkgs</code> is set, overlays specified here
         will be applied after the overlays that were already present
         in <code>nixpkgs.pkgs</code>.
+
+        Note that other options such as <code>nixpkgs.config</code> will
+        be ignored when <code>nixpkgs.pkgs</code> is set.
       '';
     };
 
