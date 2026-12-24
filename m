From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ecapture: use structuredAttrs
Date: Thu, 24 Dec 2026 10:58:26 +0000
Message-ID: <606856.patch.ddefd0665c17@nixpkgs.nixlore.dev>
In-Reply-To: <606856@nixpkgs.nixlore.dev>
References: <606856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606856/commits/ddefd0665c1735b6b4ac7451d17c2ae644eeb239
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecapture/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
index 760b23ed0b79..65a791d9ba89 100644
--- a/pkgs/by-name/ec/ecapture/package.nix
+++ b/pkgs/by-name/ec/ecapture/package.nix
@@ -134,6 +134,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Capture SSL/TLS text content without CA certificate Using eBPF";
     changelog = "https://github.com/gojue/ecapture/releases/tag/v${finalAttrs.version}";
