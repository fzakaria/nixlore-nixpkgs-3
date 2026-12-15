From: "varchargvg" <varunsaighanta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nmcli-hotspot: enable strictDeps and __structuredAttrs
Date: Tue, 15 Dec 2026 10:59:32 +0000
Message-ID: <602723.patch.435e6bb15408@nixpkgs.nixlore.dev>
In-Reply-To: <602723@nixpkgs.nixlore.dev>
References: <602723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602723/commits/435e6bb154080c6054fd7eb02bb0b6370630aff1
X-GitHub-Login: varchargvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215105932.uX3ZuwN6k0OvA8K0fIq-CiBOmfTqSOBuNbs2dztE_r4@z>

---
 pkgs/by-name/nm/nmcli-hotspot/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
index 13d60c3abae3..22457d5eb321 100644
--- a/pkgs/by-name/nm/nmcli-hotspot/package.nix
+++ b/pkgs/by-name/nm/nmcli-hotspot/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   postInstall = ''
