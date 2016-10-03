From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] network-interfaces-scripted: DefaultDependencies is a unitConfig
Date: Mon, 03 Oct 2016 16:54:35 +0000
Message-ID: <19199.patch.fc0dc65f416c@nixpkgs.nixlore.dev>
In-Reply-To: <19199@nixpkgs.nixlore.dev>
References: <19199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19199/commits/fc0dc65f416ccc3e5cc4acfca7aaf93b50890670
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: 072c1dcc4a319b80ffd4a41165cebacdbb17275a
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index c8b48b995a0a..6a8f20bab5b6 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -67,9 +67,10 @@ in
             serviceConfig = {
               Type = "oneshot";
               RemainAfterExit = true;
-              DefaultDependencies = false;
             };
 
+            unitConfig.DefaultDependencies = false;
+
             script =
               ''
                 # Set the static DNS configuration, if given.
