From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.nominatim: fix build
Date: Mon, 28 Dec 2026 11:16:31 +0000
Message-ID: <608419.patch.55b761644fed@nixpkgs.nixlore.dev>
In-Reply-To: <608419@nixpkgs.nixlore.dev>
References: <608419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608419/commits/55b761644fed7ca402ecd575fc8fb1a8ff39ddc7
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait for nginx.service and port 80 as api can reach curl before nginx is listening on port 80.
---
 nixos/tests/nominatim.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/nominatim.nix b/nixos/tests/nominatim.nix
index 4294d04fe880..f0fa8b843f9b 100644
--- a/nixos/tests/nominatim.nix
+++ b/nixos/tests/nominatim.nix
@@ -115,6 +115,8 @@ in
     # Test nominatim host
     nominatim.start()
     nominatim.wait_for_unit("nominatim.service")
+    nominatim.wait_for_unit("nginx.service")
+    nominatim.wait_for_open_port(80)
 
     # Import OSM data
     nominatim.succeed("""
@@ -147,6 +149,8 @@ in
     # Test api host
     api.start()
     api.wait_for_unit("nominatim.service")
+    api.wait_for_unit("nginx.service")
+    api.wait_for_open_port(80)
 
     # Test web API
     api.succeed("""
