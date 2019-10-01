From: "Calvin Kim" <ccychc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cmt: Update error message for cmt
Date: Tue, 01 Oct 2019 10:46:53 +0000
Message-ID: <70166.patch.a96a5f37d2a5@nixpkgs.nixlore.dev>
In-Reply-To: <70166@nixpkgs.nixlore.dev>
References: <70166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70166/commits/a96a5f37d2a50880cc3c085bb34da490aa23ba88
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added clearer error message for the failed assertion with libinput
---
 nixos/modules/services/x11/hardware/cmt.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/hardware/cmt.nix b/nixos/modules/services/x11/hardware/cmt.nix
index 95353e92098e..5ac824c5e419 100644
--- a/nixos/modules/services/x11/hardware/cmt.nix
+++ b/nixos/modules/services/x11/hardware/cmt.nix
@@ -47,7 +47,12 @@ in {
     assertions = [
       {
         assertion = !config.services.xserver.libinput.enable;
-        message = "cmt and libinput are incompatible, you cannot enable both (in services.xserver).";
+        message = ''
+          cmt and libinput are incompatible, meaning you cannot enable them both.
+          To use cmt you need to disable libinput with `services.xserver.libinput.enable = false`
+          If you haven't enabled it in configuration.nix, it's enabled by default on a
+          different xserver module.
+        '';
       }
     ];
   };
