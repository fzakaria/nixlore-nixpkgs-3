From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tt2020: set __structuredAttrs, strictDeps
Date: Thu, 31 Dec 2026 00:29:30 +0000
Message-ID: <609637.patch.b7cbf54ce8c0@nixpkgs.nixlore.dev>
In-Reply-To: <609637@nixpkgs.nixlore.dev>
References: <609637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609637/commits/b7cbf54ce8c08b0ef688c29841e95bd888347064
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt2020/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tt/tt2020/package.nix b/pkgs/by-name/tt/tt2020/package.nix
index de7fc16ea15d..0417a65285d7 100644
--- a/pkgs/by-name/tt/tt2020/package.nix
+++ b/pkgs/by-name/tt/tt2020/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "TT2020";
   version = "0.2.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "webfont"
