From: "Shaun Ren" <shaun.ren@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compton: change extraOptions type to types.lines
Date: Sat, 04 Nov 2017 15:29:53 +0000
Message-ID: <31252.patch.eca212741eb9@nixpkgs.nixlore.dev>
In-Reply-To: <31252@nixpkgs.nixlore.dev>
References: <31252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31252/commits/eca212741eb9dad7f2e5187c02077d40dd60bc05
X-GitHub-Login: shaunren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/compton.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/compton.nix b/nixos/modules/services/x11/compton.nix
index 8701354b5285..11cbcac6fa85 100644
--- a/nixos/modules/services/x11/compton.nix
+++ b/nixos/modules/services/x11/compton.nix
@@ -221,7 +221,7 @@ in {
     };
 
     extraOptions = mkOption {
-      type = types.str;
+      type = types.lines;
       default = "";
       example = ''
         unredir-if-possible = true;
