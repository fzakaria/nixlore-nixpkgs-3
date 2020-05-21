From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doas: let wheel keepEnv by default
Date: Thu, 21 May 2020 21:10:22 +0000
Message-ID: <88546.patch.ccf46a26dccd@nixpkgs.nixlore.dev>
In-Reply-To: <88546@nixpkgs.nixlore.dev>
References: <88546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88546/commits/ccf46a26dccd0a662b1a378f557d6f3de2239c4d
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this change, the behavior was inconsistent with the `sudo`
module; now, `doas` follows in `sudo`'s footsteps by permitting members
of `wheel` to keep their environment by default.
---
 nixos/modules/security/doas.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
index b81f2d0c2d52..7991d2c01e51 100644
--- a/nixos/modules/security/doas.nix
+++ b/nixos/modules/security/doas.nix
@@ -226,7 +226,7 @@ in
     security.doas.extraRules = mkOrder 600 [
       {
         groups = [ "wheel" ];
-        noPass = !cfg.wheelNeedsPassword;
+        noPass = !cfg.wheelNeedsPassword; keepEnv = true;
       }
     ];
 
