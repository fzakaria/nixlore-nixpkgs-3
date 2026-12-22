From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: enable strictDeps / structuredAttrs for aws-lc-symbols
Date: Tue, 22 Dec 2026 22:56:31 +0000
Message-ID: <606191.patch.0156be0b2bbf@nixpkgs.nixlore.dev>
In-Reply-To: <606191@nixpkgs.nixlore.dev>
References: <606191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606191/commits/0156be0b2bbf7a7c56be464c870b0c5dafa1138a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-lc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 53a0710f7177..09b0fe7bd7c0 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -38,6 +38,8 @@ let
         nativeBuildInputs = [ writableTmpDirAsHomeHook ];
         # read_symbols.go runs on the build platform
         depsBuildBuild = [ go ];
+        strictDeps = true;
+        __structuredAttrs = true;
       }
       ''
         cd "$src"
