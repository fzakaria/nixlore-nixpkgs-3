From: "Nick Spinale" <nick@nickspinale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] containerd: fix cross-compilation
Date: Mon, 16 Sep 2019 13:50:02 +0000
Message-ID: <68900.patch.12c536167d83@nixpkgs.nixlore.dev>
In-Reply-To: <68900@nixpkgs.nixlore.dev>
References: <68900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68900/commits/12c536167d83766a79618fd4aec467fc31f66656
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/containerd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
index b770c6ed0a59..e5d0d5bd93db 100644
--- a/pkgs/applications/virtualization/containerd/default.nix
+++ b/pkgs/applications/virtualization/containerd/default.nix
@@ -18,7 +18,8 @@ buildGoPackage rec {
 
   hardeningDisable = [ "fortify" ];
 
-  buildInputs = [ btrfs-progs go-md2man utillinux ];
+  nativeBuildInputs = [ go-md2man utillinux ];
+  buildInputs = [ btrfs-progs ];
   buildFlags = "VERSION=v${version}";
 
   BUILDTAGS = []
