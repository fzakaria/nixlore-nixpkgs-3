From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] libgit2: disable failing Darwin test
Date: Thu, 24 Dec 2026 09:40:58 +0000
Message-ID: <606832.patch.205116d8db31@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/205116d8db31cb127b82d8fba4c70f69d622d8c1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094058.4IcCm6mxIpD2YKrwXFTPF4R3PQ-jOKPoeuDGYIoj8vE@z>

(cherry picked from commit 951d897e47460789b629053b88b2aa5e5c427c0b)
---
 pkgs/by-name/li/libgit2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index 45f9c529e4bf..f05e36ed3068 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -88,6 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
     testArgs+=(-xrepo::init::extended_1)
     testArgs+=(-xrepo::template::extended_with_template_and_shared_mode)
 
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # macOS 27 returns EINVAL where earlier versions returned ENOTEMPTY.
+      testArgs+=(-xcheckout::icase::overwrites_links_for_folders_when_forced)
+    ''}
+
     (
       set -x
       ./libgit2_tests ''${testArgs[@]}
