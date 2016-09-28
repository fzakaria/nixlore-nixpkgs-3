From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] amazon image: fetch meta-data everytime in case if something changes
Date: Wed, 28 Sep 2016 10:13:41 +0000
Message-ID: <19031.patch.dd2ac271849e@nixpkgs.nixlore.dev>
In-Reply-To: <19031@nixpkgs.nixlore.dev>
References: <19031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19031/commits/dd2ac271849ec269780555750545874f3c5cd56d
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/amazon-image.nix | 20 +++++--------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index f9c3f2e53adc..1554ed110922 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -67,21 +67,11 @@ let cfg = config.ec2; in
 
         echo "getting EC2 instance metadata..."
 
-        if ! [ -e "$metaDir/ami-manifest-path" ]; then
-          wget -q -O "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
-        fi
-
-        if ! [ -e "$metaDir/user-data" ]; then
-          wget -q -O "$metaDir/user-data" http://169.254.169.254/1.0/user-data && chmod 600 "$metaDir/user-data"
-        fi
-
-        if ! [ -e "$metaDir/hostname" ]; then
-          wget -q -O "$metaDir/hostname" http://169.254.169.254/1.0/meta-data/hostname
-        fi
-
-        if ! [ -e "$metaDir/public-keys-0-openssh-key" ]; then
-          wget -q -O "$metaDir/public-keys-0-openssh-key" http://169.254.169.254/1.0/meta-data/public-keys/0/openssh-key
-        fi
+        # fetch metadata everytime!
+        wget -q -O "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
+        wget -q -O "$metaDir/user-data" http://169.254.169.254/1.0/user-data && chmod 600 "$metaDir/user-data"
+        wget -q -O "$metaDir/hostname" http://169.254.169.254/1.0/meta-data/hostname
+        wget -q -O "$metaDir/public-keys-0-openssh-key" http://169.254.169.254/1.0/meta-data/public-keys/0/openssh-key
 
         diskNr=0
         diskForUnionfs=
