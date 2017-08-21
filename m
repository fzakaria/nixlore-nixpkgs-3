From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cc-wrapper: Export env vars for objdump and readelf in setup-hook
Date: Mon, 21 Aug 2017 20:15:13 +0000
Message-ID: <28448.patch.f4cb1e2ffccb@nixpkgs.nixlore.dev>
In-Reply-To: <28448@nixpkgs.nixlore.dev>
References: <28448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28448/commits/f4cb1e2ffccbc3ef2ef57866869b81d61b6a2529
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix alphabetical order
---
 pkgs/build-support/cc-wrapper/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index c55bcf75a9e8..4b4c40dd1c16 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -139,7 +139,7 @@ export ${role}CC=@named_cc@
 export ${role}CXX=@named_cxx@
 
 for cmd in \
-    ar as nm objcopy ranlib strip strings size ld windres
+    ar as ld nm objcopy objdump readelf ranlib strip strings size windres
 do
     if
         PATH=$_PATH type -p "@targetPrefix@${cmd}" > /dev/null
