From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.tensorflow: use correct version of cudnn
Date: Mon, 29 Oct 2018 09:36:19 +0000
Message-ID: <49381.patch.f53b94ad38a2@nixpkgs.nixlore.dev>
In-Reply-To: <49381@nixpkgs.nixlore.dev>
References: <49381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49381/commits/f53b94ad38a2bd9572ec14c519ebed99f6dfefef
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c5870b529c1..18578350ff2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10616,7 +10616,7 @@ EOF
       cudaSupport = pkgs.config.cudaSupport or false;
       inherit (pkgs.linuxPackages) nvidia_x11;
       cudatoolkit = pkgs.cudatoolkit_9_0;
-      cudnn = pkgs.cudnn_cudatoolkit_9_0;
+      cudnn = pkgs.cudnn_7_3_cudatoolkit_9_0;
     };
 
   tensorflowWithoutCuda = self.tensorflow.override {
