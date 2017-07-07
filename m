From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] kdeApplications: add kdepimTeam maintainer list
Date: Fri, 07 Jul 2017 20:26:32 +0000
Message-ID: <27224.patch.27532073dd45@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224/commits/27532073dd450429084b55357ace61cc4dd98d60
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 207228a65b0c..90af8bf1611b 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -40,6 +40,9 @@ let
   packages = self: with self;
     let
       callPackage = self.newScope {
+        # Team of maintainers assigned to the KDE PIM suite
+        kdepimTeam = with lib.maintainers; [ ttuegel vandenoever ];
+
         mkDerivation = import ./build-support/application.nix {
           inherit lib;
           inherit srcs;
