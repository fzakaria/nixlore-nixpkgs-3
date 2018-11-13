From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: Add helpful comment.
Date: Tue, 13 Nov 2018 01:06:35 +0000
Message-ID: <50291.patch.432c28afc2e8@nixpkgs.nixlore.dev>
In-Reply-To: <50291@nixpkgs.nixlore.dev>
References: <50291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50291/commits/432c28afc2e822ecac76a14446c1adb126295aac
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intended to avoid contributor confusion as in #50231.
---
 pkgs/development/libraries/glibc/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 8b17ff9e5585..8a450959c6b2 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -10,6 +10,12 @@ callPackage ./common.nix { inherit stdenv; } {
 
     inherit withLinuxHeaders profilingLibraries installLocales withGd;
 
+    # Note:
+    # Things you write here override, and do not add to,
+    # the values in `common.nix`.
+    # (For example, if you define `patches = [...]` here, it will
+    # override the patches in `common.nix`.)
+
     NIX_NO_SELF_RPATH = true;
 
     postConfigure = ''
