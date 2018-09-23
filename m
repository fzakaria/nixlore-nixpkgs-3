From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: make isELF more precise
Date: Sun, 23 Sep 2018 20:36:41 +0000
Message-ID: <47249.patch.0de30847f2e8@nixpkgs.nixlore.dev>
In-Reply-To: <47249@nixpkgs.nixlore.dev>
References: <47249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47249/commits/0de30847f2e801b6c70638ebe406489511a4f9ad
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old check would also detect ELF files starting with ELF as
elf executable.
---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 11d0f1fbce43..7ad0840a9b60 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -211,7 +211,7 @@ isELF() {
     exec {fd}< "$fn"
     read -r -n 4 -u "$fd" magic
     exec {fd}<&-
-    if [[ "$magic" =~ ELF ]]; then return 0; else return 1; fi
+    if [[ "$magic" = "$(echo -ne "\x7fELF")" ]]; then return 0; else return 1; fi
 }
 
 # Return success if the specified file is a script (i.e. starts with
