From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmrss: set __structuredAttrs, strictDeps
Date: Mon, 14 Dec 2026 23:06:34 +0000
Message-ID: <602545.patch.8910b2f1e1a4@nixpkgs.nixlore.dev>
In-Reply-To: <602545@nixpkgs.nixlore.dev>
References: <602545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602545/commits/8910b2f1e1a4a1717c46e7f032b3d68ba554b01c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsstail/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rs/rsstail/package.nix b/pkgs/by-name/rs/rsstail/package.nix
index 50c6308796d3..10e929e7a61c 100644
--- a/pkgs/by-name/rs/rsstail/package.nix
+++ b/pkgs/by-name/rs/rsstail/package.nix
@@ -9,6 +9,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "rsstail";
   version = "2.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "folkertvanheusden";
     repo = "rsstail";
