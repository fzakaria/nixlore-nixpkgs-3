From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: mark sindre broken
Date: Wed, 02 Nov 2016 15:23:08 +0000
Message-ID: <20094.patch.5c197b2e3856@nixpkgs.nixlore.dev>
In-Reply-To: <20094@nixpkgs.nixlore.dev>
References: <20094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20094/commits/5c197b2e38563c368a5e6945fdba27aa8dd5baed
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e957f90953f5..627b0261ce95 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1051,4 +1051,7 @@ self: super: {
     librarySystemDepends = old.librarySystemDepends or [] ++ [ pkgs.systemd ];
   });
 
+  # horribly outdated (X11 interface changed a lot)
+  sindre = markBroken super.sindre;
+
 }
