From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/throne: add corresponding commands as comments after allowed action ids
Date: Thu, 17 Dec 2026 13:56:03 +0000
Message-ID: <603778.patch.9a8f7736e741@nixpkgs.nixlore.dev>
In-Reply-To: <603778@nixpkgs.nixlore.dev>
References: <603778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603778/commits/9a8f7736e74198039ab9887dccc00a5f32772398
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/throne.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/programs/throne.nix b/nixos/modules/programs/throne.nix
index b4d0682cfcd4..80923f5fdd52 100644
--- a/nixos/modules/programs/throne.nix
+++ b/nixos/modules/programs/throne.nix
@@ -47,14 +47,14 @@ in
       ) "cap_net_admin,cap_net_raw,cap_net_bind_service,cap_sys_ptrace,cap_dac_read_search+ep";
     };
 
-    # avoid resolvectl password prompt popping up three times
-    # https://github.com/SagerNet/sing-tun/blob/0686f8c4f210f4e7039c352d42d762252f9d9cf5/tun_linux.go#L1062
+    # avoid resolvectl password prompt popping up when using TUN mode
+    # https://github.com/SagerNet/sing-tun/blob/adc31e26d330ac3dc03cae1d8c268b6971dd62fd/tun_linux.go#L1191-L1228
     # We use a hack here to determine whether the requested process is ThroneCore
     # Detect whether its capabilities contain at least `net_admin` and `net_raw`.
     # This does not reduce security, as we can already bypass `resolved` with them.
     # Alternatives to consider:
     # 1. Use suid to execute as a specific user, and check username with polkit.
-    #    However, NixOS module doesn't let us to set setuid and capabilities at the
+    #    However, NixOS module doesn't let us set setuid and capabilities at the
     #    same time, and it's tricky to make both work together because of some security
     #    considerations in the kernel.
     # 2. Check cmdline to get executable path. This is insecure because the process can
@@ -72,12 +72,12 @@ in
           ''
             polkit.addRule(function(action, subject) {
               const allowedActionIds = [
-                "org.freedesktop.resolve1.flush-caches",
-                "org.freedesktop.resolve1.revert",
-                "org.freedesktop.resolve1.set-default-route",
-                "org.freedesktop.resolve1.set-dns-over-tls",
-                "org.freedesktop.resolve1.set-dns-servers",
-                "org.freedesktop.resolve1.set-domains"
+                "org.freedesktop.resolve1.flush-caches",      // resolvectl flush
+                "org.freedesktop.resolve1.revert",            // resolvectl revert
+                "org.freedesktop.resolve1.set-default-route", // resolvectl default-route
+                "org.freedesktop.resolve1.set-dns-over-tls",  // resolvectl dnsovertls
+                "org.freedesktop.resolve1.set-dns-servers",   // resolvectl dns
+                "org.freedesktop.resolve1.set-domains"        // resolvectl domain
               ];
 
               if (allowedActionIds.indexOf(action.id) !== -1) {
