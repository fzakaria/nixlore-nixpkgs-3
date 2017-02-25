From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] perlPackages.TestRunPluginTrimDisplayedFilenames: init at 0.0125
Date: Sat, 25 Feb 2017 00:04:00 +0000
Message-ID: <23161.patch.8c169299bbb4@nixpkgs.nixlore.dev>
In-Reply-To: <23161@nixpkgs.nixlore.dev>
References: <23161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23161/commits/8c169299bbb42e82603564f87c4f012753fd202f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1927b5dcdeb0..30b2e9462270 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -13170,6 +13170,21 @@ let self = _self // overrides; _self = with self; {
     };
    };
 
+  TestRunPluginTrimDisplayedFilenames = buildPerlPackage rec {
+    name = "Test-Run-Plugin-TrimDisplayedFilenames-0.0125";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/${name}.tar.gz";
+      sha256 = "2255bc5cb6ab65ee4dfff3bcdf007fb74785ff3bb439a9cef5052c66d80424a5";
+    };
+    buildInputs = [ ModuleBuild TestTrap YAMLLibYAML ];
+    propagatedBuildInputs = [ MROCompat Moose TestRun TestRunCmdLine ];
+    meta = {
+      homepage = http://web-cpan.shlomifish.org/modules/Test-Run/;
+      description = "Trim the first components";
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   TestRunValgrind = buildPerlModule rec {
     name = "Test-RunValgrind-0.0.1";
     src = fetchurl {
