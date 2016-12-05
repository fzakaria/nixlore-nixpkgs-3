From: "Tomas Hlavaty" <tomas.hlavaty@knowledgetools.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix win-dll-link.sh setup hook
Date: Mon, 05 Dec 2016 16:03:48 +0000
Message-ID: <20925.patch.aa0dbf036c56@nixpkgs.nixlore.dev>
In-Reply-To: <20925@nixpkgs.nixlore.dev>
References: <20925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20925/commits/aa0dbf036c56185bcf777ef87dc0beabab1d3937
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if a dll is symlink then dll files from the symlinked
directory need to be taken
---
 pkgs/build-support/setup-hooks/win-dll-link.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/win-dll-link.sh b/pkgs/build-support/setup-hooks/win-dll-link.sh
index be63f69ca10b..634a9d18f00d 100644
--- a/pkgs/build-support/setup-hooks/win-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/win-dll-link.sh
@@ -33,7 +33,7 @@ _linkDLLs() {
         # That DLL might have its own (transitive) dependencies,
         # so add also all DLLs from its directory to be sure.
         local dllPath2
-        for dllPath2 in "$dllPath" "$(dirname "$dllPath")"/*.dll; do
+        for dllPath2 in "$dllPath" "$(dirname $(readlink "$dllPath" || echo "$dllPath"))"/*.dll; do
             if [ -e ./"$(basename "$dllPath2")" ]; then continue; fi
             ln -sr "$dllPath2" .
             linkCount=$(($linkCount+1))
