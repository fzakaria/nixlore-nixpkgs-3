From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpcd: enable upstream tests
Date: Fri, 01 Jan 2027 00:37:29 +0000
Message-ID: <609998.patch.cff037bf280f@nixpkgs.nixlore.dev>
In-Reply-To: <609998@nixpkgs.nixlore.dev>
References: <609998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609998/commits/cff037bf280f4f66208a8c0bff6c1de993eea733
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ed765524d2b36c61348765ef40033503ef516bd)
---
 pkgs/by-name/dh/dhcpcd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index 26a0d11c76f8..56fe2f0f62e4 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  doCheck = true;
+
   # Hack to make installation succeed.  dhcpcd will still use /var/lib
   # at runtime.
   installFlags = [
