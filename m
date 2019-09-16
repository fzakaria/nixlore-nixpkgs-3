From: "Nick Spinale" <nick@nickspinale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cni: add aarch64-linux as platform
Date: Mon, 16 Sep 2019 13:50:00 +0000
Message-ID: <68900.patch.e0527cef7ace@nixpkgs.nixlore.dev>
In-Reply-To: <68900@nixpkgs.nixlore.dev>
References: <68900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68900/commits/e0527cef7ace10917e5bfc7fe797d058f4301aa9
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/cni/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/cni/default.nix b/pkgs/applications/networking/cluster/cni/default.nix
index 88dbd177da04..954f58ef2e35 100644
--- a/pkgs/applications/networking/cluster/cni/default.nix
+++ b/pkgs/applications/networking/cluster/cni/default.nix
@@ -17,6 +17,6 @@ buildGoPackage rec {
     license = licenses.asl20;
     homepage = https://github.com/containernetworking/cni;
     maintainers = with maintainers; [ offline vdemeester ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
   };
 }
