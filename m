From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] networkmanager: align with prev config: polkit, ebpf, default dns
Date: Sat, 04 May 2019 01:42:07 +0000
Message-ID: <60904.patch.df353fc7bf34@nixpkgs.nixlore.dev>
In-Reply-To: <60904@nixpkgs.nixlore.dev>
References: <60904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60904/commits/df353fc7bf3480aa25c9a041c3a5c8249437ebfc
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/network-manager/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index 96e946779328..5f3b35666d15 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -51,6 +51,12 @@ in stdenv.mkDerivation rec {
     # Allow using iwd when configured to do so
     "-Diwd=true"
     "-Dlibaudit=yes-disabled-by-default"
+    "-Dpolkit=true"
+    "-Dpolkit_agent=true"
+    # Default is symlink, we previously used resolvconf, dunno.
+    "-Dconfig_dns_rc_manager_default=resolvconf"
+    # This is experimental, but is what we've used historically AFAICT.
+    "-Debpf=true"
   ];
 
   patches = [
