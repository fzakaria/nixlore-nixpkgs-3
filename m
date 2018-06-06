From: "Thomas Kerber" <t.kerber@ed.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bumblebee: fix libbsd dependency
Date: Wed, 06 Jun 2018 14:40:11 +0000
Message-ID: <41587.patch.57e5004d94fa@nixpkgs.nixlore.dev>
In-Reply-To: <41587@nixpkgs.nixlore.dev>
References: <41587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41587/commits/57e5004d94fa1faf204ac48cf20d120ce265d8a7
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc29d48760b8..b642c7ca11b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18464,6 +18464,7 @@ with pkgs;
   };
 
   bumblebee = callPackage ../tools/X11/bumblebee {
+    libbsd = libbsd-freedesktop;
     nvidia_x11 = linuxPackages.nvidia_x11;
     nvidia_x11_i686 = if system == "x86_64-linux"
       then pkgsi686Linux.linuxPackages.nvidia_x11.override { libsOnly = true; }
