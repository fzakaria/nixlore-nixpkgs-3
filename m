From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnss-sdr: 0.0.9 -> 0.0.10
Date: Tue, 04 Jun 2019 21:02:25 +0000
Message-ID: <62704.patch.f418b3db526e@nixpkgs.nixlore.dev>
In-Reply-To: <62704@nixpkgs.nixlore.dev>
References: <62704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62704/commits/f418b3db526e602a417cdf3ddcd768bb6d6bfeaf
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gnss-sdr.org/gnss-sdr-v0010-released/
---
 pkgs/applications/radio/gnss-sdr/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/radio/gnss-sdr/default.nix b/pkgs/applications/radio/gnss-sdr/default.nix
index 6cbdea8c6867..8a1e074d923a 100644
--- a/pkgs/applications/radio/gnss-sdr/default.nix
+++ b/pkgs/applications/radio/gnss-sdr/default.nix
@@ -14,14 +14,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "gnss-sdr-${version}";
-  version = "0.0.9";
+  pname = "gnss-sdr";
+  version = "0.0.10";
 
   src = fetchFromGitHub {
-    owner = "gnss-sdr";
-    repo = "gnss-sdr";
+    owner = pname;
+    repo = pname;
     rev = "v${version}";
-    sha256 = "0gis932ly3vk7d5qvznffp54pkmbw3m6v60mxjfdj5dd3r7vf975";
+    sha256 = "0mnvwnns6dnf2g6lmiwmm43i8gzxx4wdmskkfzyjaq4js5x5kvzg";
   };
 
   buildInputs = [
