From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-sync: move to gitAndTools.git-sync
Date: Tue, 12 Jun 2018 02:26:59 +0000
Message-ID: <41876.patch.19ce96584a13@nixpkgs.nixlore.dev>
In-Reply-To: <41876@nixpkgs.nixlore.dev>
References: <41876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41876/commits/19ce96584a13482c2ae6d24cabeb3eb9c2b8b5cd
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By convention, git-related tools in nixpkgs are not added to
the top level but bundled under gitAndTools.
---
 pkgs/applications/version-management/git-and-tools/default.nix | 2 ++
 pkgs/top-level/all-packages.nix                                | 2 --
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index 9a4ef524dde9..24da6a71c580 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -95,6 +95,8 @@ rec {
 
   git-stree = callPackage ./git-stree { };
 
+  git-sync = callPackage ./git-sync { };
+
   git2cl = callPackage ./git2cl { };
 
   gitFastExport = callPackage ./fast-export { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9596e940e36..e2b28d0207d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16106,8 +16106,6 @@ with pkgs;
     python = python27;
   };
 
-  git-sync = callPackage ../applications/version-management/git-and-tools/git-sync { };
-
   gitolite = callPackage ../applications/version-management/gitolite { };
 
   inherit (gnome3) gitg;
