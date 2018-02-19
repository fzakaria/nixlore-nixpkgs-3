From: "Michael Brantley" <limeytexan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-BSD-Resource: init at 1.2911
Date: Mon, 19 Feb 2018 14:40:26 +0000
Message-ID: <35178.patch.a83716f2565a@nixpkgs.nixlore.dev>
In-Reply-To: <35178@nixpkgs.nixlore.dev>
References: <35178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35178/commits/a83716f2565adfea6eb1c1cca307eff5f64ebb86
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix              |  1 +
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index e72e320d41b1..f914dd7c6f43 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -385,6 +385,7 @@
   lheckemann = "Linus Heckemann <git@sphalerite.org>";
   lhvwb = "Nathaniel Baxter <nathaniel.baxter@gmail.com>";
   lihop = "Leroy Hopson <nixos@leroy.geek.nz>";
+  limeytexan = "Michael Brantley <limeytexan@gmail.com>";
   linquize = "Linquize <linquize@yahoo.com.hk>";
   linus = "Linus Arver <linusarver@gmail.com>";
   lluchs = "Lukas Werling <lukas.werling@gmail.com>";
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 689c088abdcb..b8ee57e8e45b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -780,6 +780,20 @@ let self = _self // overrides; _self = with self; {
     perlPreHook = "export LD=$CC";
   };
 
+  BSDResource = buildPerlPackage rec {
+    name = "BSD-Resource-1.2911";
+    src = fetchurl {
+      url = "https://cpan.metacpan.org/authors/id/J/JH/JHI/BSD-Resource-1.2911.tar.gz";
+      sha256 = "0g8c7825ng2m0yz5sy6838rvfdl8j3vm29524wjgf66ccfhgn74x";
+    };
+    buildInputs = [ TestPod TestPodCoverage ];
+    meta = {
+      maintainers = [ maintainers.limeytexan ];
+      description = "BSD process resource limit and priority functions";
+      license = stdenv.lib.licenses.artistic2;
+    };
+  };
+
   BusinessHours = buildPerlPackage rec {
     name = "Business-Hours-0.12";
     src = fetchurl {
