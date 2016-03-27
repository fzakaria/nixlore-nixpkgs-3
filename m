From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] spl: mark as broken on grsec kernels
Date: Sun, 27 Mar 2016 00:40:34 +0000
Message-ID: <14236.patch.2a097803d4a7@nixpkgs.nixlore.dev>
In-Reply-To: <14236@nixpkgs.nixlore.dev>
References: <14236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14236/commits/2a097803d4a740c60fd557829c1d3479fbb6c357
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All hydra builds against grsec kernels fail; non-grsec kernels
succeed.
---
 pkgs/os-specific/linux/spl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
index 772ff0b60098..09cdcbf8a241 100644
--- a/pkgs/os-specific/linux/spl/default.nix
+++ b/pkgs/os-specific/linux/spl/default.nix
@@ -62,5 +62,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ jcumming wizeman wkennington ];
+    broken = (kernel.features.grsecurity or false);
   };
 }
