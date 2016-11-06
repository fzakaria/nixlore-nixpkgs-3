From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] network interfaces: Reduce the start rate limit interval from 10 to 3 seconds
Date: Sun, 06 Nov 2016 15:41:21 +0000
Message-ID: <20222.patch.e8ea17d0f2ce@nixpkgs.nixlore.dev>
In-Reply-To: <20222@nixpkgs.nixlore.dev>
References: <20222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20222/commits/e8ea17d0f2ce1df24784cc00c5e8c871da771878
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-scripted.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index c50ea5c79643..72c6020ac684 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -84,6 +84,7 @@ in
             serviceConfig = {
               Type = "oneshot";
               RemainAfterExit = true;
+              StartLimitIntervalSec = 3;
             };
 
             unitConfig.DefaultDependencies = false;
