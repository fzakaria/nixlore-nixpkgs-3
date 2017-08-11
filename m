From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] release.nix: disable private apple sdks in release
Date: Fri, 11 Aug 2017 23:19:02 +0000
Message-ID: <28174.patch.10241b3c5981@nixpkgs.nixlore.dev>
In-Reply-To: <28174@nixpkgs.nixlore.dev>
References: <28174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28174/commits/10241b3c5981d434cea1ad3f6360f84316eff466
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we shouldn’t let it get into the release. This includes:

- darwin.cf-private
- darwin.osx_private_sdk
- xcode
---
 pkgs/top-level/release.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 4a946a93003c..86f98d7662e4 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -126,6 +126,12 @@ let
         pandas = unix;
         scikitlearn = unix;
       };
+
+      darwin = packagePlatforms pkgs.darwin // {
+        cf-private = {};
+        osx_private_sdk = {};
+        xcode = {};
+      };
     } ));
 
 in jobs
