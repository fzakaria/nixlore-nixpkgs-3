From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ecapture: use structuredAttrs
Date: Thu, 24 Dec 2026 10:58:26 +0000
Message-ID: <606856.patch.79030efc4ad3@nixpkgs.nixlore.dev>
In-Reply-To: <606856@nixpkgs.nixlore.dev>
References: <606856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606856/commits/79030efc4ad38d4f80d203a80cf6551e43e7de41
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224105826.AE8UNY4zFjgzEAoNGI3Bu5vmcrF8A9zqA9NbTgEZKEg@z>

---
 pkgs/by-name/ec/ecapture/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
index 0712bcd13031..4d4dae881d95 100644
--- a/pkgs/by-name/ec/ecapture/package.nix
+++ b/pkgs/by-name/ec/ecapture/package.nix
@@ -135,6 +135,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Capture SSL/TLS text content without CA certificate Using eBPF";
     changelog = "https://github.com/gojue/ecapture/releases/tag/v${finalAttrs.version}";
