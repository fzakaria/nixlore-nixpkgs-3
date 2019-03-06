From: "Alexander Kahl" <ak@sodosopa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkpolicy: 2.7 -> 2.8
Date: Wed, 06 Mar 2019 15:04:46 +0000
Message-ID: <56964.patch.85d54340ccc7@nixpkgs.nixlore.dev>
In-Reply-To: <56964@nixpkgs.nixlore.dev>
References: <56964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56964/commits/85d54340ccc797e7259acf886550befef045cc39
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/checkpolicy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/checkpolicy/default.nix b/pkgs/os-specific/linux/checkpolicy/default.nix
index 674b695b1eee..575264a483dc 100644
--- a/pkgs/os-specific/linux/checkpolicy/default.nix
+++ b/pkgs/os-specific/linux/checkpolicy/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "checkpolicy-${version}";
-  version = "2.7";
+  version = "2.8";
   inherit (libsepol) se_release se_url;
 
   src = fetchurl {
     url = "${se_url}/${se_release}/checkpolicy-${version}.tar.gz";
-    sha256 = "009j9jc0hi4l7k8f21hn8fm25n0mqgzdpd4nk30nds6d3nglf4sl";
+    sha256 = "1j4lh44nikxahkrbiz5265ar9fqxrzm6a4vlpz1mi3mq4hf83v4x";
   };
 
   nativeBuildInputs = [ bison flex ];
