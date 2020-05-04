From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: fix build against PREEMPT
Date: Mon, 04 May 2020 18:53:24 +0000
Message-ID: <86821.patch.9f71f45263b9@nixpkgs.nixlore.dev>
In-Reply-To: <86821@nixpkgs.nixlore.dev>
References: <86821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86821/commits/9f71f45263b93c32e4ab7061e1e3524283a9ef30
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 563735deeeb4..a01b22ea79e8 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -47,6 +47,11 @@ let
         # will be included in zfs 0.5.4 as well
         url = "https://gist.githubusercontent.com/satmandu/67cbae9c4d461be0e64428a1707aef1c/raw/ba0fb65f17ccce5b710e4ce86a095de577f7dfe1/k5.6.3.patch";
         sha256 = "0zay7cz078v7wcnk7xl96blp7j6y64q1migb91c7h66zkpikqvgb";
+      }) (fetchpatch {
+        # https://github.com/openzfs/zfs/issues/9745
+        # will be included in next 0.8.x release
+        url = "https://github.com/openzfs/zfs/commit/2fcab8795c7c493845bfa277d44bc443802000b8.patch";
+        sha256 = "17pbm6qhc1fr5h8jn3kkhl920km6avqw0dpnabjhq1zibkqb0pfc";
       }) ] ++ extraPatches;
 
       postPatch = optionalString buildKernel ''
