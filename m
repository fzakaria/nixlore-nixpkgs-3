From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "linuxPackages: 4.14 -> 4.19"
Date: Sat, 02 Feb 2019 17:54:52 +0000
Message-ID: <55092.patch.048c36ccaa0a@nixpkgs.nixlore.dev>
In-Reply-To: <55092@nixpkgs.nixlore.dev>
References: <55092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55092/commits/048c36ccaa0add5e5de387e9de0d3775d3fdd10d
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b861ebb4c634cd474a1c688b61ab16c9c7eb7257.

The current issues (See #54509 and #48828) are causing headaches to
users of the unstable branches.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6c96fabf908..43636245869e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14742,7 +14742,7 @@ in
   });
 
   # The current default kernel / kernel modules.
-  linuxPackages = linuxPackages_4_19;
+  linuxPackages = linuxPackages_4_14;
   linux = linuxPackages.kernel;
 
   # Update this when adding the newest kernel major version!
