From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Scrape directory index with curl instead of lynx
Date: Tue, 01 Jan 2019 13:37:41 +0000
Message-ID: <53143.patch.291eae81ff8a@nixpkgs.nixlore.dev>
In-Reply-To: <53143@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143/commits/291eae81ff8a34e1490b56f9f5b622d8b7475f6a
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/dictionaries.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index 172da7e941c8..30f801ccbb25 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -83,9 +83,9 @@ let
         # compares as newer because the versioning scheme has changed.
         versions=$(
             echo '[';
-            lynx -dump "https://ftp.gnu.org/gnu/aspell/dict/${language}/?F=0" | \
-                sed -r "s/^ +\* \[[0-9]+\]${filename}-${language}-([A-Za-z0-9_+.-]+)\.tar\.bz2$/\"\1\"/;t;d" | \
-                if [ "${language}" = "ca" ]; then grep -v 20040130-1; else cat; fi; \
+            curl -s 'https://ftp.gnu.org/gnu/aspell/dict/${language}/?F=0' | \
+                sed -r 's/.* href="${filename}-${language}-([A-Za-z0-9_+.-]+)\.tar\.bz2".*/"\1"/;t;d' | \
+                if [ '${language}' = "ca" ]; then grep -v 20040130-1; else cat; fi; \
             echo ']')
 
         # Sort versions in descending order using Nix's and take the first as the latest.
