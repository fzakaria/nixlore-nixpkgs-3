From: "Darius Jahandarie" <djahandarie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsndfile: backport fix for CVE-2025-52194
Date: Fri, 01 Jan 2027 13:19:37 +0000
Message-ID: <610146.patch.f2f70b92f9ea@nixpkgs.nixlore.dev>
In-Reply-To: <610146@nixpkgs.nixlore.dev>
References: <610146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610146/commits/f2f70b92f9ea1d063f4634343c8780d20218a7f2
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/li/libsndfile/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libsndfile/package.nix b/pkgs/by-name/li/libsndfile/package.nix
index c8d8f217dcb0..a16fe3481c30 100644
--- a/pkgs/by-name/li/libsndfile/package.nix
+++ b/pkgs/by-name/li/libsndfile/package.nix
@@ -65,6 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/libsndfile/libsndfile/commit/cdadf9a65fdc1f28da9d235eb443d5f5e57010d2.patch";
       hash = "sha256-GxyE9rYHFVT0RXjHYzHyrooqboa9SZKIR8kw1oEHffI=";
     })
+    (fetchpatch {
+      name = "CVE-2025-52194.patch";
+      url = "https://github.com/libsndfile/libsndfile/commit/7ff854d1e0bd9a751a9ff52ed980c62afced91fe.patch";
+      hash = "sha256-D3IgGI2swqu6LTpk8aGxiyZS08Dc09cUVs2pVErDogE=";
+    })
   ];
 
   nativeBuildInputs = [
