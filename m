From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix: add nixStable2
Date: Sat, 24 Feb 2018 13:00:09 +0000
Message-ID: <35468.patch.0b2a32e9c194@nixpkgs.nixlore.dev>
In-Reply-To: <35468@nixpkgs.nixlore.dev>
References: <35468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35468/commits/0b2a32e9c194b7395ec185b95787a9507300af78
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix               | 1 +
 2 files changed, 9 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index bdad32fc6afd..b9a40c5603d6 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -172,6 +172,14 @@ in rec {
     };
   }) // { perl-bindings = nixStable; };
 
+  nixStable2 = (common rec {
+    name = "nix-2.0";
+    src = fetchurl {
+      url = "http://nixos.org/releases/nix/${name}/${name}.tar.xz";
+      sha256 = "7024d327314bf92c1d3e6cccd944929828a44b24093954036bfb0115a92f5a14";
+    };
+  }) // { perl-bindings = perl-bindings { nix = nixStable2; }; };
+
   nixUnstable = (lib.lowPrio (common rec {
     name = "nix-2.0${suffix}";
     suffix = "pre5889_c287d731";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09a3025d464b..065cecc637e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19028,6 +19028,7 @@ with pkgs;
       })
     nix
     nixStable
+    nixStable2
     nixUnstable;
 
   nixops = callPackage ../tools/package-management/nixops { };
