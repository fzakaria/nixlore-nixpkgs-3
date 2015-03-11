From: "Robin Bate Boerop" <me@robinbb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Support Perl packages DistZillaPluginsCJM
Date: Wed, 11 Mar 2015 04:04:50 +0000
Message-ID: <6751.patch.f9bbdb53fcdf@nixpkgs.nixlore.dev>
In-Reply-To: <6751@nixpkgs.nixlore.dev>
References: <6751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6751/commits/f9bbdb53fcdf69eb4d62df27953c42f6b066505a
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e715b18680e4..16c1f93a0982 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3111,6 +3111,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  DistZillaPluginsCJM = buildPerlPackage {
+    name = "Dist-Zilla-Plugins-CJM-4.26";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/C/CJ/CJM/Dist-Zilla-Plugins-CJM-4.26.tar.gz;
+      sha256 = "0812afa640d5df74d9878b1434ca834a4e4ab1b69d01daeb127bb22c3cbf3e04";
+    };
+    buildInputs = [ DistZilla Filepushd TryTiny ];
+    propagatedBuildInputs = [ DistZilla FileHomeDir Moose PathClass namespaceautoclean ];
+    meta = {
+      description = "CJM's plugins for Dist::Zilla";
+      license = "perl";
+    };
+  };
+
   EmailAbstract = buildPerlPackage {
     name = "Email-Abstract-3.007";
     src = fetchurl {
