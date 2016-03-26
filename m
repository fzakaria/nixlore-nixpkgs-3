From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jool: mark broken for kernel versions > 4.3
Date: Sat, 26 Mar 2016 19:25:01 +0000
Message-ID: <14230.patch.eeca73dfaca3@nixpkgs.nixlore.dev>
In-Reply-To: <14230@nixpkgs.nixlore.dev>
References: <14230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14230/commits/eeca73dfaca3d02996c0baf90f6f022ec93330e8
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All hydra builds for kernel version >4.3 fail; the build failure
indicates changes to the kernel API used by the package.
---
 pkgs/os-specific/linux/jool/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/jool/default.nix b/pkgs/os-specific/linux/jool/default.nix
index fdb2f041a658..389dcc220536 100644
--- a/pkgs/os-specific/linux/jool/default.nix
+++ b/pkgs/os-specific/linux/jool/default.nix
@@ -26,5 +26,7 @@ stdenv.mkDerivation {
     description = "Fairly compliant SIIT and Stateful NAT64 for Linux - kernel modules";
     platforms = platforms.linux;
     maintainers = with maintainers; [ fpletz ];
+    # kernel version 4.3 is the most recent supported version
+    broken = builtins.compareVersions kernel.version "4.3" == 1;
   };
 }
