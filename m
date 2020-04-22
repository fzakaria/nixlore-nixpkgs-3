From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chromiumBeta: Mark as broken
Date: Wed, 22 Apr 2020 11:03:33 +0000
Message-ID: <85760.patch.c0439bad9390@nixpkgs.nixlore.dev>
In-Reply-To: <85760@nixpkgs.nixlore.dev>
References: <85760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85760/commits/c0439bad93900f42806872edf09ad3dcfd691773
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/browser.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 554086e5e3e5..cc3962db87b0 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -80,6 +80,11 @@ mkChromiumDerivation (base: rec {
     platforms = platforms.linux;
     hydraPlatforms = if channel == "stable" then ["aarch64-linux" "x86_64-linux"] else [];
     timeout = 172800; # 48 hours
-    broken = channel == "dev";
+    broken = channel != "stable"; # M81 is the last supported version for 19.09
+    # Reason: The build of Chromium 83 requires a lot of additional changes
+    # (LLVM 10, a newer gn version, some patches, etc.) which are unlikely to be
+    # backported to 19.09. Therefore we'll only maintain M81 for NixOS 19.09
+    # which will give us approx. one month of security updates / time for users
+    # to transition to 20.03 (as per our policy).
   };
 })
