From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] udev: be more verbose about the error
Date: Fri, 21 Jun 2019 09:30:56 +0000
Message-ID: <63609.patch.b40a38fe8a12@nixpkgs.nixlore.dev>
In-Reply-To: <63609@nixpkgs.nixlore.dev>
References: <63609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63609/commits/b40a38fe8a1203d8a3eedc61ddda4be315171dd7
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/udev.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index b80f4491ceda..83ab93bd7cfc 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -85,7 +85,7 @@ let
       for i in $import_progs $run_progs; do
         if [[ ! -x $i ]]; then
           echo "FAIL"
-          echo "$i is called in udev rules but is not executable"
+          echo "$i is called in udev rules but is not executable or does not exist"
           exit 1
         fi
       done
