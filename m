From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: fix build on NetBSD
Date: Mon, 14 Dec 2026 14:47:10 +0000
Message-ID: <602347.patch.f2fa2a25f4ed@nixpkgs.nixlore.dev>
In-Reply-To: <602347@nixpkgs.nixlore.dev>
References: <602347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602347/commits/f2fa2a25f4ed72c6ae964476cb29c2b4d381ec17
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libarchive/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index d15d1f944852..7e2ef8f4f2ab 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -58,6 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/libarchive/libarchive/commit/032c0ddead2f7acb5be56a0577159e03b3d4dc69.patch";
       hash = "sha256-KM4/R15uwNT7A0qhwrxfpMzYulxLFkuicVnvN7EnFbs=";
     })
+
+    # Fixes build on NetBSD. Unclear why it is on master, but not released.
+    # https://github.com/libarchive/libarchive/pull/3173
+    (fetchpatch {
+      url = "https://github.com/libarchive/libarchive/commit/ca1e27dd6a194b0d9524cc6842cc120cf1ebd26d.patch";
+      hash = "sha256-pYbe8Cbb4PZjDETZblsKIf0vyf/F1I5YC0PTQsZMug4=";
+    })
   ];
 
   outputs = [
