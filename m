From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] btrfs-dedupe: add new package at the latest git revision.
Date: Sat, 18 Feb 2017 12:23:55 +0000
Message-ID: <22938.patch.571744232d72@nixpkgs.nixlore.dev>
In-Reply-To: <22938@nixpkgs.nixlore.dev>
References: <22938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22938/commits/571744232d72e09808d361ddece00667c291b222
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since i didn't find any direct cargo-to-nix transition, i took pijul
as a template. also, the `crates.io`-version is 1.2, this is 1.3
plus a few later patches.
---
 .../filesystems/btrfs-dedupe/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/filesystems/btrfs-dedupe/default.nix

diff --git a/pkgs/tools/filesystems/btrfs-dedupe/default.nix b/pkgs/tools/filesystems/btrfs-dedupe/default.nix
new file mode 100644
index 000000000000..1f109aff7b4d
--- /dev/null
+++ b/pkgs/tools/filesystems/btrfs-dedupe/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit, rustPlatform, lzo, zlib }:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  name = "btrfs-dedupe-${version}";
+  version = "1.0.3-git";
+
+  src = fetchgit {
+    url = "https://gitlab.wellbehavedsoftware.com/well-behaved-software/btrfs-dedupe.git";
+    rev = "72c6a301";
+    sha256 = "1qf3kyi7ir408d321pj2qffdnngam5g2zarb0952bm50aqcl3bh0";
+  };
+
+  depsSha256 = "04jlz7nzsmg86i73w75i8rmlbk635xrg8m1dfac8h17dwb29yj6a";
+
+  buildInputs = [ lzo zlib ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://gitlab.wellbehavedsoftware.com/well-behaved-software/btrfs-dedupe";
+    description = "BTRFS deduplication utility";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ikervagyok ];
+    broken = true;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b178665b816..bdfc9412d5c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -666,6 +666,8 @@ with pkgs;
   btrfs-progs = callPackage ../tools/filesystems/btrfs-progs { };
   btrfs-progs_4_4_1 = callPackage ../tools/filesystems/btrfs-progs/4.4.1.nix { };
 
+  btrfs-dedupe = callPackage ../tools/filesystems/btrfs-dedupe/default.nix {};
+
   btrbk = callPackage ../tools/backup/btrbk { };
 
   bwm_ng = callPackage ../tools/networking/bwm-ng { };
