From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-daemon: change default to `useChroot = true`
Date: Fri, 04 Mar 2016 14:38:15 +0000
Message-ID: <13676.patch.a95ee8eaf0ee@nixpkgs.nixlore.dev>
In-Reply-To: <13676@nixpkgs.nixlore.dev>
References: <13676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13676/commits/a95ee8eaf0ee5d74f8e749f04580415256b808e0
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stricter packaging by default means less broken contributions.
---
 nixos/modules/services/misc/nix-daemon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index cf2ee20801ab..0f801678bfa9 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -100,7 +100,7 @@ in
 
       useChroot = mkOption {
         type = types.bool;
-        default = false;
+        default = true;
         description = "
           If set, Nix will perform builds in a chroot-environment that it
           will set up automatically for each build.  This prevents
