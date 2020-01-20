From: =?utf-8?q?Jonas_Sch=C3=BCrmann?= <me@jonas-schuermann.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mirrors.nix: Use HTTPS in maven mirrors
Date: Mon, 20 Jan 2020 08:57:07 +0000
Message-ID: <78087.patch.61870727de81@nixpkgs.nixlore.dev>
In-Reply-To: <78087@nixpkgs.nixlore.dev>
References: <78087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78087/commits/61870727de81a60fb5881dc00e8b5450beebdec9
X-GitHub-Login: MazeChaZer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2020-01-15, the maven central repository does no longer support HTTP.
See https://blog.sonatype.com/central-repository-moving-to-https for details.
---
 pkgs/build-support/fetchurl/mirrors.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index c0e115bca280..a0a61f7cc50b 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -425,8 +425,8 @@
 
   # Maven Central
   maven = [
-    http://repo1.maven.org/maven2/
-    http://central.maven.org/maven2/
+    https://repo1.maven.org/maven2/
+    https://central.maven.org/maven2/
   ];
 
   # Alsa Project
