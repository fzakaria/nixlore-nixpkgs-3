From: "Ramses" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] inTreeCargoUpdater: add extra hint about the required version attr
Date: Sun, 27 Dec 2026 09:17:06 +0000
Message-ID: <607971.patch.e6ed91945ccf@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971/commits/e6ed91945ccf48e2e2ca23a15380dd3ccbd5cc8d
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Winter <winter@winter.cafe>
---
 pkgs/common-updater/in-tree-cargo-updater.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/common-updater/in-tree-cargo-updater.nix b/pkgs/common-updater/in-tree-cargo-updater.nix
index 1fbfaf3876c0..c0d5a46ba772 100644
--- a/pkgs/common-updater/in-tree-cargo-updater.nix
+++ b/pkgs/common-updater/in-tree-cargo-updater.nix
@@ -42,6 +42,7 @@ let
       for file in "$manifest" "$package_file"; do
         if [[ "$(grep --extended-regexp --count "$version_line" "$file")" != 1 ]]; then
           echo "Expected exactly one line setting version $old_version in $file" >&2
+          echo "Hint: does $file include a literal "'`version = "..."`'"?" >&2
           exit 1
         fi
       done
