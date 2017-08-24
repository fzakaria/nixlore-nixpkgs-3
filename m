From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Document that systemd.services.<name>.script is the same as systemd.services.<name>.serviceConfig.ExecStart
Date: Thu, 24 Aug 2017 15:45:56 +0000
Message-ID: <28539.patch.7380b84eec3d@nixpkgs.nixlore.dev>
In-Reply-To: <28539@nixpkgs.nixlore.dev>
References: <28539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28539/commits/7380b84eec3dad48d50e6f112c5daf9ff64c7332
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce potential confusion.
---
 nixos/modules/system/boot/systemd-unit-options.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 9be10a8283ed..a3e6f337ba62 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -232,7 +232,10 @@ in rec {
     script = mkOption {
       type = types.lines;
       default = "";
-      description = "Shell commands executed as the service's main process.";
+      description = ''
+        Shell commands executed as the service's main process. Note that this is
+        functionally equivalent to <literal>serviceConfig.ExecStart</literal>.
+      '';
     };
 
     scriptArgs = mkOption {
