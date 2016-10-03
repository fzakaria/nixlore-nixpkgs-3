From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] kernel: Allow disabling sound
Date: Mon, 03 Oct 2016 12:32:50 +0000
Message-ID: <19194.patch.91c41b9ed2da@nixpkgs.nixlore.dev>
In-Reply-To: <19194@nixpkgs.nixlore.dev>
References: <19194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19194/commits/91c41b9ed2daec39e24b08a17f238bb29adc9a8e
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index d7dab32e2971..2da63cd6c0ce 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -185,11 +185,11 @@ with stdenv.lib;
   ''}
 
   # Sound.
-  SND_DYNAMIC_MINORS y
-  SND_AC97_POWER_SAVE y # AC97 Power-Saving Mode
-  SND_HDA_INPUT_BEEP y # Support digital beep via input layer
-  SND_USB_CAIAQ_INPUT y
-  PSS_MIXER y # Enable PSS mixer (Beethoven ADSP-16 and other compatible)
+  SND_DYNAMIC_MINORS? y
+  SND_AC97_POWER_SAVE? y # AC97 Power-Saving Mode
+  SND_HDA_INPUT_BEEP? y # Support digital beep via input layer
+  SND_USB_CAIAQ_INPUT? y
+  PSS_MIXER? y # Enable PSS mixer (Beethoven ADSP-16 and other compatible)
 
   # USB serial devices.
   USB_SERIAL_GENERIC y # USB Generic Serial Driver
