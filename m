From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot-resolver: fix cpu usage in kres-gc-cache
Date: Thu, 27 Feb 2020 15:27:40 +0000
Message-ID: <81188.patch.384587f36fb0@nixpkgs.nixlore.dev>
In-Reply-To: <81188@nixpkgs.nixlore.dev>
References: <81188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81188/commits/384587f36fb0a4b880c12b240a8d868806629a65
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/knot-resolver/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
index c1c826b78129..f5cfa74597e3 100644
--- a/pkgs/servers/dns/knot-resolver/default.nix
+++ b/pkgs/servers/dns/knot-resolver/default.nix
@@ -25,6 +25,13 @@ unwrapped = stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.labs.nic.cz/knot/knot-resolver/commit/e3946fd3.diff";
+      sha256 = "0pnhk6wzzpd5li1ljffa6c0l239q1wanprh6km49v6n0crxx1b5f";
+    })
+  ];
+
   # Path fixups for the NixOS service.
   postPatch = ''
     patch meson.build <<EOF
