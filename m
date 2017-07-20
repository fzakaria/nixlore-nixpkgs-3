From: "Rob Vermaas" <rob.vermaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/79] Add file with Azure image locations, similar to ec2-amis.nix. Will be used by nixops.
Date: Thu, 20 Jul 2017 14:40:56 +0000
Message-ID: <27522.patch.ec313abdcef7@nixpkgs.nixlore.dev>
In-Reply-To: <27522@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522/commits/ec313abdcef77fa1b4143aa7497bb22ecd4503c5
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e93f26847ea41cce6633b6a0feb6ce31b0722d5d)
---
 nixos/modules/virtualisation/azure-images.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 nixos/modules/virtualisation/azure-images.nix

diff --git a/nixos/modules/virtualisation/azure-images.nix b/nixos/modules/virtualisation/azure-images.nix
new file mode 100644
index 000000000000..22c82fc14f65
--- /dev/null
+++ b/nixos/modules/virtualisation/azure-images.nix
@@ -0,0 +1,5 @@
+let self = {
+  "16.09" = "https://nixos.blob.core.windows.net/images/nixos-image-16.09.1694.019dcc3-x86_64-linux.vhd";
+
+  latest = self."16.09";
+}; in self
