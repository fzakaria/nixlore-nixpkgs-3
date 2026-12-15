From: "varchargvg" <varunsaighanta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nmcli-hotspot: init at 0.1.4
Date: Tue, 15 Dec 2026 21:10:04 +0000
Message-ID: <602957.patch.f73caef2b167@nixpkgs.nixlore.dev>
In-Reply-To: <602957@nixpkgs.nixlore.dev>
References: <602957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602957/commits/f73caef2b16769334e54854164b036c1d8dfbcce
X-GitHub-Login: varchargvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215211004.HFTlPLQEqYrIv7AG47Vn8WkpikLJnWKMMnM69R--AuI@z>

---
 pkgs/by-name/nm/nmcli-hotspot/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
index 34637ee96b6e..053d02c518dd 100644
--- a/pkgs/by-name/nm/nmcli-hotspot/package.nix
+++ b/pkgs/by-name/nm/nmcli-hotspot/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   postInstall = ''
