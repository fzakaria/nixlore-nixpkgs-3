From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] remove `fetch-ssh-keys` service (disabled in comment)
Date: Wed, 07 Nov 2018 04:58:55 +0000
Message-ID: <49854.patch.bf967e6f9a88@nixpkgs.nixlore.dev>
In-Reply-To: <49854@nixpkgs.nixlore.dev>
References: <49854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49854/commits/bf967e6f9a88b091487d9cbffaa9cf63d2fac5be
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/google-compute-image.nix   | 63 +------------------
 1 file changed, 1 insertion(+), 62 deletions(-)

diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index f976b2770506..0d2d25d30752 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -56,67 +56,6 @@ in
       inherit config lib pkgs;
     };
 
-    # TODO: remove this, NixOS/nixpkgs#33004
-    # systemd.services.fetch-ssh-keys =
-    #   { description = "Fetch host keys and authorized_keys for root user";
-
-    #     wantedBy = [ "sshd.service" ];
-    #     before = [ "sshd.service" ];
-    #     after = [ "network-online.target" ];
-    #     wants = [ "network-online.target" ];
-
-    #     script = let wget = "${pkgs.wget}/bin/wget --retry-connrefused -t 15 --waitretry=10 --header='Metadata-Flavor: Google'";
-    #                  mktemp = "mktemp --tmpdir=/run"; in
-    #       ''
-    #         # When dealing with cryptographic keys, we want to keep things private.
-    #         umask 077
-    #         # Don't download the SSH key if it has already been downloaded
-    #         echo "Obtaining SSH keys..."
-    #         mkdir -m 0700 -p /root/.ssh
-    #         AUTH_KEYS=$(${mktemp})
-    #         ${wget} -O $AUTH_KEYS http://metadata.google.internal/computeMetadata/v1/instance/attributes/sshKeys
-    #         if [ -s $AUTH_KEYS ]; then
-
-    #           # Read in key one by one, split in case Google decided
-    #           # to append metadata (it does sometimes) and add to
-    #           # authorized_keys if not already present.
-    #           touch /root/.ssh/authorized_keys
-    #           NEW_KEYS=$(${mktemp})
-    #           # Yes this is a nix escape of two single quotes.
-    #           while IFS=''' read -r line || [[ -n "$line" ]]; do
-    #             keyLine=$(echo -n "$line" | cut -d ':' -f2)
-    #             IFS=' ' read -r -a array <<< "$keyLine"
-    #             if [ ''${#array[@]} -ge 3 ]; then
-    #               echo ''${array[@]:0:3} >> $NEW_KEYS
-    #               echo "Added ''${array[@]:2} to authorized_keys"
-    #             fi
-    #           done < $AUTH_KEYS
-    #           mv $NEW_KEYS /root/.ssh/authorized_keys
-    #           chmod 600 /root/.ssh/authorized_keys
-    #           rm -f $KEY_PUB
-    #         else
-    #           echo "Downloading http://metadata.google.internal/computeMetadata/v1/project/attributes/sshKeys failed."
-    #           false
-    #         fi
-    #         rm -f $AUTH_KEYS
-    #         SSH_HOST_KEYS_DIR=$(${mktemp} -d)
-    #         ${wget} -O $SSH_HOST_KEYS_DIR/ssh_host_ed25519_key http://metadata.google.internal/computeMetadata/v1/instance/attributes/ssh_host_ed25519_key
-    #         ${wget} -O $SSH_HOST_KEYS_DIR/ssh_host_ed25519_key.pub http://metadata.google.internal/computeMetadata/v1/instance/attributes/ssh_host_ed25519_key_pub
-    #         if [ -s $SSH_HOST_KEYS_DIR/ssh_host_ed25519_key -a -s $SSH_HOST_KEYS_DIR/ssh_host_ed25519_key.pub ]; then
-    #             mv -f $SSH_HOST_KEYS_DIR/ssh_host_ed25519_key* /etc/ssh/
-    #             chmod 600 /etc/ssh/ssh_host_ed25519_key
-    #             chmod 644 /etc/ssh/ssh_host_ed25519_key.pub
-    #         else
-    #             echo "Setup of ssh host keys from http://metadata.google.internal/computeMetadata/v1/instance/attributes/ failed."
-    #             false
-    #         fi
-    #         rm -rf $SSH_HOST_KEYS_DIR
-    #       '';
-    #     serviceConfig.Type = "oneshot";
-    #     serviceConfig.RemainAfterExit = true;
-    #     serviceConfig.StandardError = "journal+console";
-    #     serviceConfig.StandardOutput = "journal+console";
-    #   };
-
   };
+
 }
