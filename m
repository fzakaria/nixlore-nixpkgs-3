From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zramSwap: default to 1 device
Date: Thu, 19 Apr 2018 14:44:31 +0000
Message-ID: <39155.patch.dd5e2a08fbb0@nixpkgs.nixlore.dev>
In-Reply-To: <39155@nixpkgs.nixlore.dev>
References: <39155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39155/commits/dd5e2a08fbb0ea321885c7e36b3c072bf3d2aef7
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One device per cpu is only needed for kernel 3.14
---
 nixos/modules/config/zram.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
index ae1b0a6c8e11..b8adb51765f6 100644
--- a/nixos/modules/config/zram.nix
+++ b/nixos/modules/config/zram.nix
@@ -26,15 +26,16 @@ in
         description = ''
           Enable in-memory compressed swap space provided by the zram kernel
           module. It is recommended to enable only for kernel 3.14 or higher.
+          See https://www.kernel.org/doc/Documentation/blockdev/zram.txt
         '';
       };
 
       numDevices = mkOption {
-        default = 4;
+        default = 1;
         type = types.int;
         description = ''
           Number of zram swap devices to create. It should be equal to the
-          number of CPU cores your system has.
+          number of CPU cores your system has for kernel < v3.15.
         '';
       };
 
