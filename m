From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] trezor-agent: system service for trezor-gpg-agent
Date: Wed, 27 Sep 2017 04:12:57 +0000
Message-ID: <29831.patch.2ed846b29a04@nixpkgs.nixlore.dev>
In-Reply-To: <29831@nixpkgs.nixlore.dev>
References: <29831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29831/commits/2ed846b29a048a6193940fa21bb6dbe0af3b9390
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows you to use your Trezor as a GnuPG agent
---
 nixos/modules/programs/gnupg.nix | 36 +++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index addc9dcca87e..85b43e60ecd0 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -52,6 +52,27 @@ in
         Enables GnuPG network certificate management daemon with socket-activation for every user session.
       '';
     };
+
+    trezor-agent.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable the Trezor GnuPG agent service, which allows you to use your
+        Trezor as a GnuPG agent for signing and decrypting.
+      '';
+    };
+
+    trezor-agent.configPath = mkOption {
+      type = types.string;
+      default = "/var/empty";
+      example = "/home/alice/.gnupg/trezor";
+      description = ''
+        The GNUPGHOME path for your Trezor GnuPG config. See
+        https://github.com/romanz/trezor-agent/blob/master/README-GPG.md on how
+        to set this up.
+      '';
+    };
+
   };
 
   config = mkIf cfg.agent.enable {
@@ -96,6 +117,19 @@ in
         message = "You can't use ssh-agent and GnuPG agent with SSH support enabled at the same time!";
       }
     ];
-  };
+  } // (mkIf cfg.trezor-agent.enable  {
+    systemd.user.services.trezor-agent = {
+      description = "Trezor GnuPG Agent";
+
+      wantedBy = [ "default.target" ];
+      path = [ pkgs.gnupg ];
+
+      environment = {
+        GNUPGHOME=cfg.trezor-agent.configPath;
+      };
+
+      serviceConfig.ExecStart = "${pkgs.python27Packages.trezor_agent}/bin/trezor-gpg-agent";
+    };
+  });
 
 }
