From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] xvfb-run: enable structuredAttrs, use hash
Date: Sat, 12 Dec 2026 15:19:30 +0000
Message-ID: <601400.patch.66734fed8e22@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/66734fed8e220c75961a0b05c2c472251c8aedb3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151930.p9mqpCVzMmjJzBKEBzvGjuR-3HRj-pZxKX2rzgMsQTc@z>

---
 pkgs/by-name/xv/xvfb-run/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xv/xvfb-run/package.nix b/pkgs/by-name/xv/xvfb-run/package.nix
index 6743ee4b1fa4..0ea2a5a82309 100644
--- a/pkgs/by-name/xv/xvfb-run/package.nix
+++ b/pkgs/by-name/xv/xvfb-run/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
     owner = "archlinux";
     repo = "svntogit-packages";
     rev = "87f67054c49b32511893acd22be94c47ecd44b4a";
-    sha256 = "sha256-KEg92RYgJd7naHFDKbdXEy075bt6NLcmX8VhQROHVPs=";
+    hash = "sha256-KEg92RYgJd7naHFDKbdXEy075bt6NLcmX8VhQROHVPs=";
   };
 
   nativeBuildInputs = [
@@ -80,6 +80,8 @@ stdenvNoCC.mkDerivation {
     updateScript = ./update.sh;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Convenience script to run a virtualized X-Server";
     homepage = "https://github.com/archlinux/svntogit-packages";
