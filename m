From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stencila: disable LTO to avoid build timeouts
Date: Tue, 29 Dec 2026 15:03:21 +0000
Message-ID: <608961.patch.ae4d89ed9e1f@nixpkgs.nixlore.dev>
In-Reply-To: <608961@nixpkgs.nixlore.dev>
References: <608961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608961/commits/ae4d89ed9e1f485d61aa1f8cb830794c0e655e8a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stencila/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stencila/package.nix b/pkgs/by-name/st/stencila/package.nix
index 6189658a4de3..9c2ae1cc315a 100644
--- a/pkgs/by-name/st/stencila/package.nix
+++ b/pkgs/by-name/st/stencila/package.nix
@@ -41,6 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--bin=stencila"
   ];
 
+  # Upstream enables thin LTO, whose phase is silent and may exceed build
+  # timeouts. Disabling it showed no measurable runtime difference.
+  env.CARGO_PROFILE_RELEASE_LTO = "false";
+
   nativeBuildInputs = [
     cmake
     pkg-config
