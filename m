From: "Dmitry Bushev" <bushevdv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix fetch-ssh-keys url
Date: Sat, 23 Dec 2017 11:10:31 +0000
Message-ID: <33004.patch.26183d776bd2@nixpkgs.nixlore.dev>
In-Reply-To: <33004@nixpkgs.nixlore.dev>
References: <33004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33004/commits/26183d776bd23ba0e30f8f90c859b03b2c1fd9c1
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/google-compute-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index e3b3e6a5f4ab..c4926000a552 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -211,7 +211,7 @@ in
           echo "Obtaining SSH keys..."
           mkdir -m 0700 -p /root/.ssh
           AUTH_KEYS=$(${mktemp})
-          ${wget} -O $AUTH_KEYS http://metadata.google.internal/computeMetadata/v1/project/attributes/sshKeys
+          ${wget} -O $AUTH_KEYS http://metadata.google.internal/computeMetadata/v1/instance/attributes/sshKeys
           if [ -s $AUTH_KEYS ]; then
 
             # Read in key one by one, split in case Google decided
@@ -232,7 +232,7 @@ in
             chmod 600 /root/.ssh/authorized_keys
             rm -f $KEY_PUB
           else
-            echo "Downloading http://metadata.google.internal/computeMetadata/v1/project/attributes/sshKeys failed."
+            echo "Downloading http://metadata.google.internal/computeMetadata/v1/instance/attributes/sshKeys failed."
             false
           fi
           rm -f $AUTH_KEYS
