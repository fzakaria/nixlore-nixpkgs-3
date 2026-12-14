From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libcanberra: enable structuredAttrs
Date: Mon, 14 Dec 2026 21:30:59 +0000
Message-ID: <602503.patch.e008ac21ae59@nixpkgs.nixlore.dev>
In-Reply-To: <602503@nixpkgs.nixlore.dev>
References: <602503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602503/commits/e008ac21ae598460e40afee98584cac7bbb6787f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcanberra/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index 8cc550652824..d866c26617c4 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -80,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     gtkModule = "/lib/gtk-3.0/";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Implementation of the XDG Sound Theme and Name Specifications";
     mainProgram = "canberra-gtk-play";
