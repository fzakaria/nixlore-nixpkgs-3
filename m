From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.bcc: fix build
Date: Mon, 04 Mar 2019 18:02:57 +0000
Message-ID: <56833.patch.a55c66c6ae15@nixpkgs.nixlore.dev>
In-Reply-To: <56833@nixpkgs.nixlore.dev>
References: <56833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56833/commits/a55c66c6ae15576e65155eb545ebeb8702961f1f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flex is needed as buildInput too (headers, libfl),
recent strictDeps change in python caught this.

Fixes #56724
---
 pkgs/os-specific/linux/bcc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
index d66c5dad7716..885de8163be3 100644
--- a/pkgs/os-specific/linux/bcc/default.nix
+++ b/pkgs/os-specific/linux/bcc/default.nix
@@ -19,7 +19,7 @@ python.pkgs.buildPythonApplication rec {
   buildInputs = [
     llvmPackages.llvm llvmPackages.clang-unwrapped kernel
     elfutils luajit netperf iperf
-    systemtap.stapBuild
+    systemtap.stapBuild flex
   ];
 
   patches = [
