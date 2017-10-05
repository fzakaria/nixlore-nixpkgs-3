From: "Carl Sverre" <accounts@carlsverre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase-gui: 1.0.25-20170714172717.73f9070 -> 1.0.33-20171003193427.d9ceb86ac
Date: Thu, 05 Oct 2017 01:22:17 +0000
Message-ID: <30112.patch.e504b60ee3f4@nixpkgs.nixlore.dev>
In-Reply-To: <30112@nixpkgs.nixlore.dev>
References: <30112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30112/commits/e504b60ee3f432415890aab1afb50a48eb24c09e
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase-gui/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/keybase-gui/default.nix b/pkgs/tools/security/keybase-gui/default.nix
index a45a6ea2a04c..61bd52acbd98 100644
--- a/pkgs/tools/security/keybase-gui/default.nix
+++ b/pkgs/tools/security/keybase-gui/default.nix
@@ -37,10 +37,14 @@ let
 in
 stdenv.mkDerivation rec {
   name = "keybase-gui-${version}";
-  version = "1.0.25-20170714172717.73f9070";
+
+  # lookup latest version here:
+  # https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/index.html
+  version = "1.0.33-20171003193427.d9ceb86ac";
+
   src = fetchurl {
     url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version}_amd64.deb";
-    sha256 = "0yrq18rrc30f7ymajvd71r29z1by7h6abyaxx2gmrg648qgc6zv4";
+    sha256 = "0sqani2fy5jzqmz35md1bdw2vwpx91l87b6s3x9z53halzq7vfy6";
   };
   phases = ["unpackPhase" "installPhase" "fixupPhase"];
   unpackPhase = ''
