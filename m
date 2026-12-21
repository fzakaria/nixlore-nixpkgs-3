From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: put build directories on the target
Date: Mon, 21 Dec 2026 11:49:46 +0000
Message-ID: <605468.patch.ca55f27bdd81@nixpkgs.nixlore.dev>
In-Reply-To: <605468@nixpkgs.nixlore.dev>
References: <605468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605468/commits/ca55f27bdd812be699d6d6a69b96a95a6ffa4824
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 43e4e747b216..094e5b62c454 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -247,6 +247,11 @@ trap 'rm -rf "$tmpdir"' EXIT
 # store temporary files on target filesystem by default
 export TMPDIR=${TMPDIR:-$tmpdir}
 
+# Builds no longer use TMPDIR, and Lix creates them in the state
+# directory of the running system, so put them on the target as Nix
+# does.  A build-dir given with --option comes later and wins.
+extraBuildFlags=(--option build-dir "$mountPoint/nix/var/nix/builds" "${extraBuildFlags[@]}")
+
 sub="auto?trusted=1"
 
 # Copy the NixOS/Nixpkgs sources to the target as the initial contents
