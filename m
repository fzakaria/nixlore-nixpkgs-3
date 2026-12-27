From: "Victor Sannier" <victor.sannier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] htp: enable strictDeps and structuredAttrs
Date: Sun, 27 Dec 2026 14:52:46 +0000
Message-ID: <608082.patch.2d9c638b3f7e@nixpkgs.nixlore.dev>
In-Reply-To: <608082@nixpkgs.nixlore.dev>
References: <608082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608082/commits/2d9c638b3f7ec1227e864d89d87ccfdd7939717e
X-GitHub-Login: vsannier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ht/htp/package.nix b/pkgs/by-name/ht/htp/package.nix
index a274212ea925..afa76aa643c3 100644
--- a/pkgs/by-name/ht/htp/package.nix
+++ b/pkgs/by-name/ht/htp/package.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-GQAiJW3CslKKCvSiypJOJhIzHK9LAxUBGhp7HcS/IU0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   enableParallelBuilding = true;
 
   buildPhase = ''
