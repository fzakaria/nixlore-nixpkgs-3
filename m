From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grsecurity: assert that the configured kernel supports grsecurity
Date: Sat, 30 May 2015 23:30:28 +0000
Message-ID: <8080.patch.86fb007af6d6@nixpkgs.nixlore.dev>
In-Reply-To: <8080@nixpkgs.nixlore.dev>
References: <8080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8080/commits/86fb007af6d6b67e5f7f9027b7911984311686c6
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/grsecurity.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/security/grsecurity.nix b/nixos/modules/security/grsecurity.nix
index 16187f398b14..d7164aa6fbc1 100644
--- a/nixos/modules/security/grsecurity.nix
+++ b/nixos/modules/security/grsecurity.nix
@@ -223,6 +223,12 @@ in
   };
 
   config = mkIf cfg.enable {
+    assertions =
+      [ { assertion = config.boot.kernelPackages.kernel.features.grsecurity or false;
+          message = "the selected kernel does not support grsecurity";
+        }
+      ];
+
     /*
     assertions =
       [ { assertion = cfg.stable || cfg.testing;
