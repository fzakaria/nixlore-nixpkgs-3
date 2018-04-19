From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zramSwap: remove mentions of old kernels
Date: Thu, 19 Apr 2018 14:44:32 +0000
Message-ID: <39155.patch.8e3a14549ffd@nixpkgs.nixlore.dev>
In-Reply-To: <39155@nixpkgs.nixlore.dev>
References: <39155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39155/commits/8e3a14549ffde6b721d77185ae64ddcc4831e490
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/zram.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
index b8adb51765f6..c1748812821e 100644
--- a/nixos/modules/config/zram.nix
+++ b/nixos/modules/config/zram.nix
@@ -25,7 +25,7 @@ in
         type = types.bool;
         description = ''
           Enable in-memory compressed swap space provided by the zram kernel
-          module. It is recommended to enable only for kernel 3.14 or higher.
+          module.
           See https://www.kernel.org/doc/Documentation/blockdev/zram.txt
         '';
       };
@@ -34,8 +34,7 @@ in
         default = 1;
         type = types.int;
         description = ''
-          Number of zram swap devices to create. It should be equal to the
-          number of CPU cores your system has for kernel < v3.15.
+          Number of zram swap devices to create.
         '';
       };
 
