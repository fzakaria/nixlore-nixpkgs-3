From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] torsocks: enable install check
Date: Sun, 04 Dec 2016 18:06:41 +0000
Message-ID: <20902.patch.07c0cdcba279@nixpkgs.nixlore.dev>
In-Reply-To: <20902@nixpkgs.nixlore.dev>
References: <20902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20902/commits/07c0cdcba279be30faf8b1fd4443b274d3785f90
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/torsocks.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/tor/torsocks.nix b/pkgs/tools/security/tor/torsocks.nix
index a28d477d3f87..466dc4b4e46c 100644
--- a/pkgs/tools/security/tor/torsocks.nix
+++ b/pkgs/tools/security/tor/torsocks.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
       src/bin/torsocks.in
   '';
 
+  doInstallCheck = true;
+  installCheckTarget = "check-recursive";
+
   meta = {
     description      = "Wrapper to safely torify applications";
     homepage         = http://code.google.com/p/torsocks/;
