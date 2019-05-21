From: "Sascha Grunert" <sgrunert@suse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cri-o: update to all packages
Date: Tue, 21 May 2019 07:12:14 +0000
Message-ID: <61792.patch.34d15b3526bc@nixpkgs.nixlore.dev>
In-Reply-To: <61792@nixpkgs.nixlore.dev>
References: <61792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61792/commits/34d15b3526bc9ec943ced6d61ff2ac8e3f092bd8
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add CRI-O to the all packages file, which has been missed with the init
commit.

Signed-off-by: Sascha Grunert <sgrunert@suse.com>
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c41cf93d8972..6f7ec679e889 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21215,6 +21215,8 @@ in
 
   crispyDoom = callPackage ../games/crispy-doom { };
 
+  cri-o = callPackage ../applications/virtualization/cri-o {};
+
   ckan = callPackage ../games/ckan { };
 
   cockatrice = libsForQt5.callPackage ../games/cockatrice {  };
