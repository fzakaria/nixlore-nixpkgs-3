From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.repath-studio: remove speech-dispatcher
Date: Tue, 15 Dec 2026 21:32:39 +0000
Message-ID: <602965.patch.fb4dfa43ee78@nixpkgs.nixlore.dev>
In-Reply-To: <602965@nixpkgs.nixlore.dev>
References: <602965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602965/commits/fb4dfa43ee7851c467e5b8ebcf4057ff7a0776ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 69bb96a378239583bb921f49cd8951f5f2721a56)
---
 nixos/tests/repath-studio.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/repath-studio.nix b/nixos/tests/repath-studio.nix
index e47e36cc2ef7..fb0bdc9ef4a5 100644
--- a/nixos/tests/repath-studio.nix
+++ b/nixos/tests/repath-studio.nix
@@ -20,6 +20,9 @@
         services.xserver.enable = true;
         test-support.displayManager.auto.user = "alice";
 
+        # reduce closure size for this test
+        services.speechd.enable = false;
+
         environment.systemPackages = with pkgs; [
           xdotool
           repath-studio
