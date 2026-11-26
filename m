From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vscodium-from-source: set __structuredAttrs
Date: Thu, 26 Nov 2026 19:56:17 +0000
Message-ID: <593801.patch.7cfe7edf0a7c@nixpkgs.nixlore.dev>
In-Reply-To: <593801@nixpkgs.nixlore.dev>
References: <593801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593801/commits/7cfe7edf0a7cdc73ad0f52d9c585faf108617053
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscodium-from-source/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vs/vscodium-from-source/package.nix b/pkgs/by-name/vs/vscodium-from-source/package.nix
index d338e87280ac..ace32fbff91b 100644
--- a/pkgs/by-name/vs/vscodium-from-source/package.nix
+++ b/pkgs/by-name/vs/vscodium-from-source/package.nix
@@ -96,6 +96,9 @@ stdenv.mkDerivation (
     pname = "vscodium";
     version = "1.143.17232";
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     src = fetchFromGitHub {
       owner = "VSCodium";
       repo = "vscodium";
