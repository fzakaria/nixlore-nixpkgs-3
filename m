From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.bcc: fix build
Date: Thu, 07 Mar 2019 22:43:50 +0000
Message-ID: <57051.patch.dd7d9d6fe249@nixpkgs.nixlore.dev>
In-Reply-To: <57051@nixpkgs.nixlore.dev>
References: <57051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57051/commits/dd7d9d6fe249fa525c736044845e3cf8a0050a57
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
index c676e3b52fcf..f5166a1c8403 100644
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
