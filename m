From: "rhokue" <48916416+rhokue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: Workaround to make `which` a run-time dependency
Date: Fri, 05 Apr 2019 01:12:06 +0000
Message-ID: <58989.patch.18db8e98f563@nixpkgs.nixlore.dev>
In-Reply-To: <58989@nixpkgs.nixlore.dev>
References: <58989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58989/commits/18db8e98f563aa6290f1a25a16c50ea7ded88ac7
X-GitHub-Login: rhokue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for issue https://github.com/NixOS/nixpkgs/issues/58963
---
 pkgs/applications/science/math/R/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 562874ccc136..da015c979472 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation rec {
     echo >>etc/Renviron.in "TZDIR=${tzdata}/share/zoneinfo"
   '';
 
+  postInstall = "echo ${which} > $out/nix-support/ugly-hack";
+
   installTargets = [ "install" "install-info" "install-pdf" ];
 
   doCheck = true;
