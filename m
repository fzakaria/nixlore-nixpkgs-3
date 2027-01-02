From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: 4.6.10 -> 4.6.11
Date: Sat, 02 Jan 2027 15:33:29 +0000
Message-ID: <610658.patch.6448a2fb2574@nixpkgs.nixlore.dev>
In-Reply-To: <610658@nixpkgs.nixlore.dev>
References: <610658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610658/commits/6448a2fb25742280626f1880b3c23721345b45f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.wireshark.org/docs/relnotes/wireshark-4.6.11

(cherry picked from commit 38e167d470fa0825204eb11399a89d1f67711400)
---
 pkgs/by-name/wi/wireshark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
index c85ffa443282..65d7f405c76a 100644
--- a/pkgs/by-name/wi/wireshark/package.nix
+++ b/pkgs/by-name/wi/wireshark/package.nix
@@ -60,7 +60,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wireshark-${if withQt then "qt" else "cli"}";
-  version = "4.6.10";
+  version = "4.6.11";
 
   outputs = [
     "out"
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "wireshark";
     owner = "wireshark";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vgv2U6YSXylF5lu6i5BHN5uY24ZQcGX0DZbv3G5UXoA=";
+    hash = "sha256-hmJSB6RfgUnFMClJ7oQBL/A/PHlifVm0orS+7Pi+//k=";
     # GitLab expands export-subst refs, which change over time
     # https://github.com/NixOS/nixpkgs/issues/84312
     postFetch = ''
