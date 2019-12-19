From: "gustavderdrache" <aford@forumone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oniguruma: set CMake flags for static builds
Date: Thu, 19 Dec 2019 15:20:01 +0000
Message-ID: <75950.patch.468d752667cf@nixpkgs.nixlore.dev>
In-Reply-To: <75950@nixpkgs.nixlore.dev>
References: <75950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75950/commits/468d752667cf3c44639f220ea4e63747d7343054
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 687086b6ed3b..33cd6c47f7fb 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -243,4 +243,6 @@ in {
   ) super.ocaml-ng;
   
   python27 = super.python27.override { static = true; };
+
+  oniguruma = super.oniguruma.overrideAttrs (_: { cmakeFlags = ["-DBUILD_SHARED_LIBS=OFF"]; });
 }
