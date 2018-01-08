From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] must use "sshd" user otherwise duosec does not work in multi user mode
Date: Mon, 08 Jan 2018 03:49:50 +0000
Message-ID: <33597.patch.85c8ad415dd3@nixpkgs.nixlore.dev>
In-Reply-To: <33597@nixpkgs.nixlore.dev>
References: <33597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33597/commits/85c8ad415dd34548217beec82c9d7acd6e3bd7d9
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/duosecurity/duo_unix/issues/89#issuecomment-272062632
---
 nixos/modules/security/duosec.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
index 7aaf284317ef..df6108dede7c 100644
--- a/nixos/modules/security/duosec.nix
+++ b/nixos/modules/security/duosec.nix
@@ -25,14 +25,14 @@ let
   loginCfgFile = optional cfg.ssh.enable
     { source = pkgs.writeText "login_duo.conf" configFile;
       mode   = "0600";
-      uid    = config.ids.uids.root;
+      user   = "sshd";
       target = "duo/login_duo.conf";
     };
 
   pamCfgFile = optional cfg.pam.enable
     { source = pkgs.writeText "pam_duo.conf" configFile;
       mode   = "0600";
-      uid    = config.ids.uids.root;
+      user   = "sshd";
       target = "duo/pam_duo.conf";
     };
 in
