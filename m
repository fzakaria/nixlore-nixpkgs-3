From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] makeLinuxHeaders: expose via passthru on linuxHeaders
Date: Mon, 06 Jan 2020 17:05:00 +0000
Message-ID: <77103.patch.7adff80c91d5@nixpkgs.nixlore.dev>
In-Reply-To: <77103@nixpkgs.nixlore.dev>
References: <77103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77103/commits/7adff80c91d58eaa8617580b6031a046075cd668
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel-headers/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 59e5695babfd..9c4e82e73126 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -67,6 +67,10 @@ let
       find "$out" -name '..install.cmd' -print0 | xargs -0 rm
     '';
 
+    passthru = {
+      inherit makeLinuxHeaders;
+    };
+
     meta = with lib; {
       description = "Header files and scripts for Linux kernel";
       license = licenses.gpl2;
