From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] accelio: mark as broken on grsec kernels
Date: Sun, 27 Mar 2016 00:40:37 +0000
Message-ID: <14236.patch.8f261d717d76@nixpkgs.nixlore.dev>
In-Reply-To: <14236@nixpkgs.nixlore.dev>
References: <14236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14236/commits/8f261d717d76ede4bf52e35e717522dbbd11029e
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All hydra builds against grsec kernels fail.
---
 pkgs/development/libraries/accelio/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/accelio/default.nix b/pkgs/development/libraries/accelio/default.nix
index 8aa2dc6bb798..76c5cf32bbdb 100644
--- a/pkgs/development/libraries/accelio/default.nix
+++ b/pkgs/development/libraries/accelio/default.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation rec {
     platforms = with platforms; linux ++ freebsd;
     maintainers = with maintainers; [ wkennington ];
     # kernel 4.2 is the most recent supported kernel
-    broken = kernel != null && builtins.compareVersions kernel.version "4.2" == 1;
+    broken = kernel != null &&
+      (builtins.compareVersions kernel.version "4.2" == 1 ||
+       (kernel.features.grsecurity or false));
   };
 }
