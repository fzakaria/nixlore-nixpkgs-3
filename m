From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] accelio: kernel 4.2 is the most recent supported kernel
Date: Sat, 26 Mar 2016 19:17:29 +0000
Message-ID: <14229.patch.74838cd03da1@nixpkgs.nixlore.dev>
In-Reply-To: <14229@nixpkgs.nixlore.dev>
References: <14229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14229/commits/74838cd03da1e8b8da4825fcac5717e43f2ed166
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All Hydra builds on more recent kernels fail; from reading
the accelio documentation, I get the impression that 4.2 is
the most recent supported kernel version.
---
 pkgs/development/libraries/accelio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/accelio/default.nix b/pkgs/development/libraries/accelio/default.nix
index 637976977b14..8aa2dc6bb798 100644
--- a/pkgs/development/libraries/accelio/default.nix
+++ b/pkgs/development/libraries/accelio/default.nix
@@ -55,5 +55,7 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     platforms = with platforms; linux ++ freebsd;
     maintainers = with maintainers; [ wkennington ];
+    # kernel 4.2 is the most recent supported kernel
+    broken = kernel != null && builtins.compareVersions kernel.version "4.2" == 1;
   };
 }
