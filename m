From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] futo-restic: init at 0.20.0+futo.3
Date: Sun, 20 Dec 2026 02:00:34 +0000
Message-ID: <604904.patch.0090f6db6cef@nixpkgs.nixlore.dev>
In-Reply-To: <604904@nixpkgs.nixlore.dev>
References: <604904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604904/commits/0090f6db6cef8bd8163ef194ced69a1fa3f8ccb9
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restic/futo-restic.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/re/restic/futo-restic.nix

diff --git a/pkgs/by-name/re/restic/futo-restic.nix b/pkgs/by-name/re/restic/futo-restic.nix
new file mode 100644
index 000000000000..faa60d9d5eb9
--- /dev/null
+++ b/pkgs/by-name/re/restic/futo-restic.nix
@@ -0,0 +1,16 @@
+{
+  fetchFromGitHub,
+  lib,
+  restic,
+  ...
+}:
+restic.overrideAttrs (_: {
+  version = "0.20.0+futo.3";
+  src = fetchFromGitHub {
+    owner = "futo-org";
+    repo = "restic";
+    rev = "194ce8411d68489dfa8122e80a6a263556c8c49a";
+    hash = "sha256-jARGKf9qGbMEH8Y2tQPpGqtXEP67dG0qeegeuOLbFlE=";
+  };
+  vendorHash = "sha256-0X3DE/thqkDe0dKLboz9YrN5xTMwroovEbmjq2PNyek=";
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 564f79099b3a..d628e709c252 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6967,6 +6967,8 @@ with pkgs;
       fusePackages.fuse_3
   );
 
+  futo-restic = callPackage ../by-name/re/restic/futo-restic.nix { };
+
   gpm-ncurses = gpm.override { withNcurses = true; };
 
   btop-cuda = btop.override { cudaSupport = true; };
