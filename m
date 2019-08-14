From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia_x11_beta: stable -> 435.17
Date: Wed, 14 Aug 2019 00:45:37 +0000
Message-ID: <66597.patch.97ee49cf2339@nixpkgs.nixlore.dev>
In-Reply-To: <66597@nixpkgs.nixlore.dev>
References: <66597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66597/commits/97ee49cf23397dc5366302174d93d0ffe48c5d05
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 82ac359158b9..dbcfff58772d 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -19,7 +19,12 @@ rec {
   stable = if stdenv.hostPlatform.system == "x86_64-linux" then stable_430 else legacy_390;
 
   # No active beta right now
-  beta = stable;
+  beta = generic {
+    version = "435.17";
+    sha256_64bit = "19p9v5km1kfw45ghqmzgawa2fdq559jj6h1dkbnkbbzhp2syq757";
+    settingsSha256 = "1i3bmsrgzwpahsgxyffly2hipxbparnr63c1xvb63wmivbad3fg9";
+    persistencedSha256 = "0pifk6nzbyr08hs6229v91jnawg0dgfcqyv1n4yl2fbaqcrw1bfq";
+  };
 
   stable_430 = generic {
     version = "430.40";
