From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libguestfs-appliance: enable strictDeps and structuredAttrs
Date: Sat, 26 Dec 2026 18:36:59 +0000
Message-ID: <607728.patch.720a0c40fbf4@nixpkgs.nixlore.dev>
In-Reply-To: <607728@nixpkgs.nixlore.dev>
References: <607728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607728/commits/720a0c40fbf4072acf122a875df91677d8e81de8
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libguestfs-appliance/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
index 20d5b9f84384..586a4cc26981 100644
--- a/pkgs/by-name/li/libguestfs-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-appliance/package.nix
@@ -8,6 +8,9 @@ stdenvNoCC.mkDerivation rec {
   pname = "libguestfs-appliance";
   version = "1.61.7";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
     hash = "sha256-VNkbmpqUoYZHf2dUNT0f8mJ5QVu+0kRDB5rNqutXyS8=";
