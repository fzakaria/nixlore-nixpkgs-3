From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] mirrorbits: build with Go 1.11
Date: Wed, 06 Mar 2019 00:09:33 +0000
Message-ID: <56927.patch.ee81ceb5cfc2@nixpkgs.nixlore.dev>
In-Reply-To: <56927@nixpkgs.nixlore.dev>
References: <56927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56927/commits/ee81ceb5cfc2346f75d88dd0820eadd52cf9df66
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c304d8443d11..c5888e53f319 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4261,7 +4261,11 @@ in
 
   miredo = callPackage ../tools/networking/miredo { };
 
-  mirrorbits = callPackage ../servers/mirrorbits { };
+  mirrorbits = callPackage ../servers/mirrorbits {
+    # XXX: bettercap is failing with Go 1.12. Error is related to cgo, an
+    # update to this package might fix it.
+    buildGoPackage = buildGo111Package;
+  };
 
   mitmproxy = callPackage ../tools/networking/mitmproxy { };
 
