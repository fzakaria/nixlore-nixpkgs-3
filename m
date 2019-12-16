From: "Leonhard Markert" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lorri: add git to daemon path
Date: Mon, 16 Dec 2019 09:17:02 +0000
Message-ID: <75754.patch.70207a534ac3@nixpkgs.nixlore.dev>
In-Reply-To: <75754@nixpkgs.nixlore.dev>
References: <75754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75754/commits/70207a534ac33dc81040804ba9a2764f611be312
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lorri's daemon invokes Nix which requires Git on its path.
https://github.com/target/lorri/issues/255

(cherry picked from commit 56622fa339118b89d14a86ea4d56d3d0f3b5b6ba)
---
 nixos/modules/services/development/lorri.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
index 68264ee869d1..c843aa56d133 100644
--- a/nixos/modules/services/development/lorri.nix
+++ b/nixos/modules/services/development/lorri.nix
@@ -32,7 +32,7 @@ in {
       description = "Lorri Daemon";
       requires = [ "lorri.socket" ];
       after = [ "lorri.socket" ];
-      path = with pkgs; [ config.nix.package gnutar gzip ];
+      path = with pkgs; [ config.nix.package git gnutar gzip ];
       serviceConfig = {
         ExecStart = "${pkgs.lorri}/bin/lorri daemon";
         PrivateTmp = true;
