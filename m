From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] trezor-agent: system service for trezor-gpg-agent
Date: Sun, 17 Dec 2017 20:23:57 +0000
Message-ID: <32773.patch.e04ddd31888b@nixpkgs.nixlore.dev>
In-Reply-To: <32773@nixpkgs.nixlore.dev>
References: <32773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32773/commits/e04ddd31888b0921f57d142e90dd74e767798f45
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows you to use your Trezor as a GnuPG agent
---
 nixos/modules/programs/gnupg.nix | 36 +++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index addc9dcca87e..413721bfa8ba 100644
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
+      wantedBy = [ "multi-user.target" ];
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
