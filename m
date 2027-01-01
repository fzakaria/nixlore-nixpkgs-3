From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] catamaran: set __structuredAttrs, srictDeps
Date: Fri, 01 Jan 2027 22:30:15 +0000
Message-ID: <610326.patch.a4bd129b8275@nixpkgs.nixlore.dev>
In-Reply-To: <610326@nixpkgs.nixlore.dev>
References: <610326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610326/commits/a4bd129b8275127348f2b74d9586ba75690d8a94
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catamaran/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/catamaran/package.nix b/pkgs/by-name/ca/catamaran/package.nix
index 32c107f7aa7d..5aca7a9ac1b3 100644
--- a/pkgs/by-name/ca/catamaran/package.nix
+++ b/pkgs/by-name/ca/catamaran/package.nix
@@ -8,6 +8,9 @@ stdenvNoCC.mkDerivation {
   pname = "catamaran";
   version = "0-unstable-2024-03-02";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://www.1001fonts.com/download/catamaran.zip";
     stripRoot = false;
