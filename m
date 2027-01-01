From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel-one-mono: set __structuredAttrs, strictDeps
Date: Fri, 01 Jan 2027 22:32:39 +0000
Message-ID: <610328.patch.24f51ab2168a@nixpkgs.nixlore.dev>
In-Reply-To: <610328@nixpkgs.nixlore.dev>
References: <610328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610328/commits/24f51ab2168a210f9931c37a8a79b8f86063dd83
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-one-mono/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/intel-one-mono/package.nix b/pkgs/by-name/in/intel-one-mono/package.nix
index c660c6ebab29..1f23c7980703 100644
--- a/pkgs/by-name/in/intel-one-mono/package.nix
+++ b/pkgs/by-name/in/intel-one-mono/package.nix
@@ -10,6 +10,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "intel-one-mono";
   version = "1.4.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   srcs = [
     (fetchurl {
       url = "https://github.com/intel/intel-one-mono/releases/download/V${finalAttrs.version}/otf.zip";
