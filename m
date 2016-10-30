From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netcat-openbsd: install man page
Date: Sun, 30 Oct 2016 01:01:45 +0000
Message-ID: <19982.patch.bbe9159725d7@nixpkgs.nixlore.dev>
In-Reply-To: <19982@nixpkgs.nixlore.dev>
References: <19982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19982/commits/bbe9159725d73a77922953b3cd17c862451ba59a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netcat-openbsd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/netcat-openbsd/default.nix b/pkgs/tools/networking/netcat-openbsd/default.nix
index e71abcd8a2c8..9933b512006f 100644
--- a/pkgs/tools/networking/netcat-openbsd/default.nix
+++ b/pkgs/tools/networking/netcat-openbsd/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     install -Dm0755 nc $out/bin/nc
+    install -Dm0644 nc.1 $out/share/man/man1/nc.1
   '';
 
   meta = {
