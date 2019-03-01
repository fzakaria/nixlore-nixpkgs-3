From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/youtrack: add hostname to path
Date: Fri, 01 Mar 2019 14:17:10 +0000
Message-ID: <56578.patch.c568dad2539f@nixpkgs.nixlore.dev>
In-Reply-To: <56578@nixpkgs.nixlore.dev>
References: <56578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56578/commits/c568dad2539fc3375583e04b9791fa58619c5af2
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/youtrack.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/youtrack.nix b/nixos/modules/services/web-apps/youtrack.nix
index 6ad38028a641..691cbdc8d1d5 100644
--- a/nixos/modules/services/web-apps/youtrack.nix
+++ b/nixos/modules/services/web-apps/youtrack.nix
@@ -121,6 +121,7 @@ in
       environment.YOUTRACK_JVM_OPTS = "${extraAttr}";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
+      path = with pkgs; [ unixtools.hostname ];
       serviceConfig = {
         Type = "simple";
         User = "youtrack";
