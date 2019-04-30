From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/tests/prometheus-2.nix: increase diskSize of the store machine
Date: Tue, 30 Apr 2019 16:30:28 +0000
Message-ID: <60500.patch.6a59dc35f6a4@nixpkgs.nixlore.dev>
In-Reply-To: <60500@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500/commits/6a59dc35f6a4f54ec84dd5c7447e855fde3d4688
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to fix the following error in the test on aarch64-linux:

store# [  126.911144] thanos[739]: level=error ts=2019-06-16T14:00:26.59870538Z caller=main.go:182 msg="running command failed" err="error executing compaction: first pass of downsampling failed: create dir: mkdir /var/lib/thanos-compact/downsample: no space left on device"
store# [  126.942655] systemd[1]: thanos-compact.service: Main process exited, code=exited, status=1/FAILURE
---
 nixos/tests/prometheus-2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/prometheus-2.nix b/nixos/tests/prometheus-2.nix
index 3e2c675b7c62..219c47c73d95 100644
--- a/nixos/tests/prometheus-2.nix
+++ b/nixos/tests/prometheus-2.nix
@@ -132,6 +132,7 @@ in import ./make-test.nix {
     };
 
     store = { pkgs, ... }: {
+      virtualisation.diskSize = 2 * 1024;
       environment.systemPackages = with pkgs; [ jq thanos ];
       services.thanos.store = {
         enable = true;
