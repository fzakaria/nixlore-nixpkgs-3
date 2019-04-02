From: "Ken Micklas" <kmicklas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove unrecognized "float" settings for Android aarch32 systems
Date: Tue, 02 Apr 2019 18:01:18 +0000
Message-ID: <58828.patch.7afd5e3e7a1a@nixpkgs.nixlore.dev>
In-Reply-To: <58828@nixpkgs.nixlore.dev>
References: <58828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58828/commits/7afd5e3e7a1a5ea8a2a33d6f371f7af21a955106
X-GitHub-Login: kmicklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 1ed072e94645..dd84cc097510 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -258,7 +258,6 @@ rec {
     name = "armeabi";
     gcc = {
       arch = "armv5te";
-      float = "soft";
       float-abi = "soft";
     };
   };
@@ -268,7 +267,6 @@ rec {
     name = "armeabi-v7a";
     gcc = {
       arch = "armv7-a";
-      float = "hard";
       float-abi = "softfp";
       fpu = "vfpv3-d16";
     };
