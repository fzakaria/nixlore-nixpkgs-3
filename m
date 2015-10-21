From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] plasma-workspace: use impure wrappers
Date: Wed, 21 Oct 2015 14:31:00 +0000
Message-ID: <10514.patch.175e158419d7@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/175e158419d75345937574f603b378168ae6e895
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/plasma-workspace/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
index 6ecc56cdb301..a2843a192907 100644
--- a/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-workspace/default.nix
@@ -40,6 +40,7 @@ plasmaPackage {
   '';
   postInstall = ''
     export QT_WRAPPER_IMPURE=1
+    export KDE_WRAPPER_IMPURE=1
     wrapKDEProgram "$out/bin/ksmserver"
     wrapKDEProgram "$out/bin/plasmawindowed"
     wrapKDEProgram "$out/bin/kcminit_startup"
