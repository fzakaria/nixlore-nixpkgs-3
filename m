From: "aske" <aske@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] espeak-ng: use instead of espeak
Date: Mon, 05 Sep 2016 00:18:58 +0000
Message-ID: <18306.patch.f0cf058c130c@nixpkgs.nixlore.dev>
In-Reply-To: <18306@nixpkgs.nixlore.dev>
References: <18306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18306/commits/f0cf058c130cdd0716e56107ff40b3873ad7715f
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5863ae40d62..0bd530b60679 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12961,9 +12961,10 @@ in
     pythonPackages = python3Packages;
   };
 
-  espeak = callPackage ../applications/audio/espeak { };
+  espeak-classic = callPackage ../applications/audio/espeak { };
 
   espeak-ng = callPackage ../applications/audio/espeak-ng { };
+  espeak = self.espeak-ng;
 
   espeakedit = callPackage ../applications/audio/espeak/edit.nix { };
 
