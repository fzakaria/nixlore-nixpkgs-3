From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux kernel: deprecate argsOverride
Date: Fri, 24 Nov 2017 22:11:56 +0000
Message-ID: <32014.patch.f0a735420211@nixpkgs.nixlore.dev>
In-Reply-To: <32014@nixpkgs.nixlore.dev>
References: <32014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32014/commits/f0a7354202110eec7d35c2fb0fada3a5ccad59db
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argsOverride were introduced in 31fa2cd52bef42d670c569cb8951509c89c143b0 (#1654).
It seems simpler to just override the default values with the attrs themselves.
It also makes it more intuitive to use. (See #31596).
---
 pkgs/os-specific/linux/kernel/generic.nix                   | 4 +++-
 pkgs/os-specific/linux/kernel/linux-4.13.nix                | 4 ++--
 pkgs/os-specific/linux/kernel/linux-4.14.nix                | 4 ++--
 pkgs/os-specific/linux/kernel/linux-4.4.nix                 | 4 ++--
 pkgs/os-specific/linux/kernel/linux-4.9.nix                 | 4 ++--
 pkgs/os-specific/linux/kernel/linux-beagleboard.nix         | 4 ++--
 pkgs/os-specific/linux/kernel/linux-hardened-copperhead.nix | 4 ++--
 pkgs/os-specific/linux/kernel/linux-mptcp.nix               | 2 +-
 pkgs/os-specific/linux/kernel/linux-rpi.nix                 | 4 ++--
 pkgs/os-specific/linux/kernel/linux-samus-4.12.nix          | 4 ++--
 pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix    | 4 ++--
 pkgs/os-specific/linux/kernel/linux-testing.nix             | 4 ++--
 12 files changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index c2f4e6843f59..cf032b713790 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -27,10 +27,12 @@
 , extraMeta ? {}
 , hostPlatform
 , ...
-}:
+} @ args:
 
 assert stdenv.isLinux;
 
+if args ? argsOverride then throw "'argsOverride' is deprecated for linux kernels." else
+
 let
 
   lib = stdenv.lib;
diff --git a/pkgs/os-specific/linux/kernel/linux-4.13.nix b/pkgs/os-specific/linux/kernel/linux-4.13.nix
index bc940e0bc1bb..21aee25f6591 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.13.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.13.nix
@@ -1,6 +1,6 @@
 { stdenv, hostPlatform, fetchurl, perl, buildLinux, ... } @ args:
 
-import ./generic.nix (args // rec {
+import ./generic.nix (rec {
   version = "4.13.15";
   extraMeta.branch = "4.13";
 
@@ -8,4 +8,4 @@ import ./generic.nix (args // rec {
     url = "mirror://kernel/linux/kernel/v4.x/linux-${version}.tar.xz";
     sha256 = "1cnixf90pi9xsb8p1sncwcnl5acp8b46xxxmsizk335knmn919g4";
   };
-} // (args.argsOverride or {}))
+} // args)
diff --git a/pkgs/os-specific/linux/kernel/linux-4.14.nix b/pkgs/os-specific/linux/kernel/linux-4.14.nix
index 71a9c9322ebd..a17809149122 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.14.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.14.nix
@@ -2,7 +2,7 @@
 
 with stdenv.lib;
 
-import ./generic.nix (args // rec {
+import ./generic.nix (rec {
   version = "4.14.1";
 
   # modDirVersion needs to be x.y.z, will automatically add .0 if needed
@@ -15,4 +15,4 @@ import ./generic.nix (args // rec {
     url = "mirror://kernel/linux/kernel/v4.x/linux-${version}.tar.xz";
     sha256 = "1rsdrdapjw8lhm8dyckwxfihykirbkincm5k0lwwx1pr09qgdfbg";
   };
-} // (args.argsOverride or {}))
+} // args)
diff --git a/pkgs/os-specific/linux/kernel/linux-4.4.nix b/pkgs/os-specific/linux/kernel/linux-4.4.nix
index bff438fa0a27..8d25f9ebfecb 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.4.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.4.nix
@@ -1,6 +1,6 @@
 { stdenv, hostPlatform, fetchurl, perl, buildLinux, ... } @ args:
 
-import ./generic.nix (args // rec {
+import ./generic.nix (rec {
   version = "4.4.100";
   extraMeta.branch = "4.4";
 
@@ -8,4 +8,4 @@ import ./generic.nix (args // rec {
     url = "mirror://kernel/linux/kernel/v4.x/linux-${version}.tar.xz";
     sha256 = "0kyi3cplkd839alyd6vsw2cqkb523zfsrjb2d6ygcddxqjcwsdlr";
   };
-} // (args.argsOverride or {}))
+} // args)
diff --git a/pkgs/os-specific/linux/kernel/linux-4.9.nix b/pkgs/os-specific/linux/kernel/linux-4.9.nix
index 96fe2223b94e..c9bb67ce7fb8 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.9.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.9.nix
@@ -1,6 +1,6 @@
 { stdenv, hostPlatform, fetchurl, perl, buildLinux, ... } @ args:
 
-import ./generic.nix (args // rec {
+import ./generic.nix (rec {
   version = "4.9.64";
   extraMeta.branch = "4.9";
 
@@ -8,4 +8,4 @@ import ./generic.nix (args // rec {
     url = "mirror://kernel/linux/kernel/v4.x/linux-${version}.tar.xz";
     sha256 = "1h1h71nyiwvx2jy3j3yjazya6gz3k47bhm00mm311syaplhp0qhr";
   };
-} // (args.argsOverride or {}))
+} // args)
diff --git a/pkgs/os-specific/linux/kernel/linux-beagleboard.nix b/pkgs/os-specific/linux/kernel/linux-beagleboard.nix
index 33885a082d63..fd74f849e68f 100644
--- a/pkgs/os-specific/linux/kernel/linux-beagleboard.nix
+++ b/pkgs/os-specific/linux/kernel/linux-beagleboard.nix
@@ -4,7 +4,7 @@ let
   modDirVersion = "4.9.61";
   tag = "r76";
 in
-import ./generic.nix (args // rec {
+import ./generic.nix (rec {
   version = "${modDirVersion}-ti-${tag}";
   inherit modDirVersion;
 
@@ -22,4 +22,4 @@ import ./generic.nix (args // rec {
   } // (args.features or {});
 
   extraMeta.hydraPlatforms = [];
-} // (args.argsOverride or {}))
+} // args)
diff --git a/pkgs/os-specific/linux/kernel/linux-hardened-copperhead.nix b/pkgs/os-specific/linux/kernel/linux-hardened-copperhead.nix
index b85fef006973..812785b0cf80 100644
--- a/pkgs/os-specific/linux/kernel/linux-hardened-copperhead.nix
+++ b/pkgs/os-specific/linux/kernel/linux-hardened-copperhead.nix
@@ -15,7 +15,7 @@ let
 
   modDirVersion = "${modVersion}-hardened";
 in
-import ./generic.nix (args // {
+import ./generic.nix ( {
   inherit modDirVersion;
 
   version = "${version}-${revision}";
@@ -27,4 +27,4 @@ import ./generic.nix (args // {
     repo = "linux-hardened";
     rev = "${version}.${revision}";
   };
-} // (args.argsOverride or {}))
+} // args)
diff --git a/pkgs/os-specific/linux/kernel/linux-mptcp.nix b/pkgs/os-specific/linux/kernel/linux-mptcp.nix
index 92b202100a63..2d67f24c3448 100644
--- a/pkgs/os-specific/linux/kernel/linux-mptcp.nix
+++ b/pkgs/os-specific/linux/kernel/linux-mptcp.nix
@@ -43,4 +43,4 @@ import ./generic.nix (rec {
     TCP_CONG_BALIA m
 
   '' + (args.extraConfig or "");
-} // args // (args.argsOverride or {}))
+} //  args)
diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index fb97aa579df0..fc6a2259b574 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -4,7 +4,7 @@ let
   modDirVersion = "4.9.59";
   tag = "1.20171029";
 in
-stdenv.lib.overrideDerivation (import ./generic.nix (args // rec {
+stdenv.lib.overrideDerivation (import ./generic.nix (rec {
   version = "${modDirVersion}-${tag}";
   inherit modDirVersion;
 
@@ -20,7 +20,7 @@ stdenv.lib.overrideDerivation (import ./generic.nix (args // rec {
   } // (args.features or {});
 
   extraMeta.hydraPlatforms = [];
-})) (oldAttrs: {
+} // (removeAttrs args ["features"]))) (oldAttrs: {
   postConfigure = ''
     # The v7 defconfig has this set to '-v7' which screws up our modDirVersion.
     sed -i $buildRoot/.config -e 's/^CONFIG_LOCALVERSION=.*/CONFIG_LOCALVERSION=""/'
diff --git a/pkgs/os-specific/linux/kernel/linux-samus-4.12.nix b/pkgs/os-specific/linux/kernel/linux-samus-4.12.nix
index f262dfe34b79..ea6d92e9e1d6 100644
--- a/pkgs/os-specific/linux/kernel/linux-samus-4.12.nix
+++ b/pkgs/os-specific/linux/kernel/linux-samus-4.12.nix
@@ -2,7 +2,7 @@
 
 assert stdenv.is64bit;
 
-import ./generic.nix (args // rec {
+import ./generic.nix (rec {
   version = "4.12.2";
   extraMeta.branch = "4.12-2";
 
@@ -15,4 +15,4 @@ import ./generic.nix (args // rec {
     }; in "${upstream}/build/linux";
 
   extraMeta.hydraPlatforms = [];
-} // (args.argsOverride or {}))
+} // args)
diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index a104cc5393c3..d6eb3afacd4e 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -1,6 +1,6 @@
 { stdenv, hostPlatform, fetchgit, perl, buildLinux, ... } @ args:
 
-import ./generic.nix (args // rec {
+import ./generic.nix (rec {
   version = "4.11.2017.08.23";
   modDirVersion = "4.11.0";
   extraMeta.branch = "master";
@@ -19,5 +19,5 @@ import ./generic.nix (args // rec {
   # Should the testing kernels ever be built on Hydra?
   extraMeta.hydraPlatforms = [];
 
-} // (args.argsOverride or {}))
+} // args)
 
diff --git a/pkgs/os-specific/linux/kernel/linux-testing.nix b/pkgs/os-specific/linux/kernel/linux-testing.nix
index 54e37e721303..4d11c8cc9406 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing.nix
@@ -1,6 +1,6 @@
 { stdenv, hostPlatform, fetchurl, perl, buildLinux, ... } @ args:
 
-import ./generic.nix (args // rec {
+import ./generic.nix (rec {
   version = "4.14-rc8";
   modDirVersion = "4.14.0-rc8";
   extraMeta.branch = "4.14";
@@ -13,4 +13,4 @@ import ./generic.nix (args // rec {
   # Should the testing kernels ever be built on Hydra?
   extraMeta.hydraPlatforms = [];
 
-} // (args.argsOverride or {}))
+} // args)
