From: "Mark Laws" <mdl@60hz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Curses: new package
Date: Sat, 12 Sep 2015 15:16:00 +0000
Message-ID: <9827.patch.92b925d81103@nixpkgs.nixlore.dev>
In-Reply-To: <9827@nixpkgs.nixlore.dev>
References: <9827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9827/commits/92b925d8110355cd60812ee40e38c77b3edef6f9
X-GitHub-Login: drvink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 849d840220c1..71b8e62b931b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2336,6 +2336,20 @@ let self = _self // overrides; _self = with self; {
     buildInputs = [ Clone ];
   };
 
+  Curses = buildPerlPackage {
+    name = "Curses-1.32";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/G/GI/GIRAFFED/Curses-1.32.tgz;
+      sha256 = "0l569g8saw20ka5z4h17xpn0mcwfxg3jnsg6cnbnv034g7yl9fjx";
+    };
+    propagatedBuildInputs = [ pkgs.ncurses ];
+    NIX_CFLAGS_LINK = "-lncurses";
+    meta = {
+      description = "Perl bindings to ncurses";
+      license = stdenv.lib.licenses.artistic1;
+    };
+  };
+
   CwdGuard = buildPerlModule rec {
     name = "Cwd-Guard-0.04";
     src = fetchurl {
