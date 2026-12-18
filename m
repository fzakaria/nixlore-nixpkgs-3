From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] video-compare: enable __structuredAttrs and strictDeps
Date: Fri, 18 Dec 2026 18:06:47 +0000
Message-ID: <604333.patch.f008de66e08d@nixpkgs.nixlore.dev>
In-Reply-To: <604333@nixpkgs.nixlore.dev>
References: <604333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604333/commits/f008de66e08dbd9338d67706969317dd0fe20deb
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/video-compare/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vi/video-compare/package.nix b/pkgs/by-name/vi/video-compare/package.nix
index ac6304185841..27a7a35e365b 100644
--- a/pkgs/by-name/vi/video-compare/package.nix
+++ b/pkgs/by-name/vi/video-compare/package.nix
@@ -12,6 +12,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "video-compare";
   version = "20261224";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "pixop";
     repo = "video-compare";
