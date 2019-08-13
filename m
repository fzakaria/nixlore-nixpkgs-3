From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/misc/crashdump: remove idle=poll (fix #66464)
Date: Tue, 13 Aug 2019 22:54:55 +0000
Message-ID: <66593.patch.011fa89b9248@nixpkgs.nixlore.dev>
In-Reply-To: <66593@nixpkgs.nixlore.dev>
References: <66593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66593/commits/011fa89b92489f6126f38edb9b9a6dc921bf8aac
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, "idle=poll" would severely overheat some CPUs
---
 nixos/modules/misc/crashdump.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/misc/crashdump.nix b/nixos/modules/misc/crashdump.nix
index 6e0b49fa9af0..3c47e79d0512 100644
--- a/nixos/modules/misc/crashdump.nix
+++ b/nixos/modules/misc/crashdump.nix
@@ -58,7 +58,6 @@ in
        "crashkernel=${crashdump.reservedMemory}"
        "nmi_watchdog=panic"
        "softlockup_panic=1"
-       "idle=poll"
       ];
       kernelPatches = [ {
         name = "crashdump-config";
