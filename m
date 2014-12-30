From: "Russell O'Connor" <oconnorr@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] google-compute-image.nix: unconditionally clean up /root/key.pub /root/authorized-keys-metadata
Date: Tue, 30 Dec 2014 22:19:45 +0000
Message-ID: <5515.patch.6382e16014af@nixpkgs.nixlore.dev>
In-Reply-To: <5515@nixpkgs.nixlore.dev>
References: <5515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5515/commits/6382e16014af0e33e33c2e8bdd4fc52fe18c195c
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/google-compute-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index 808b64501829..287081be01b7 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -150,8 +150,8 @@ in
                         echo "new key added to authorized_keys"
                     fi
                     chmod 600 /root/.ssh/authorized_keys
-                    rm -f /root/key.pub /root/authorized-keys-metadata
                 fi
+                rm -f /root/key.pub /root/authorized-keys-metadata
           fi
 
           echo "obtaining SSH private host key..."
