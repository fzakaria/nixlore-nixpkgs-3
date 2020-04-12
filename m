From: "kraem" <ebrin.ronnie@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa: include patch to group dir symlinks with dirs
Date: Sun, 12 Apr 2020 10:09:09 +0000
Message-ID: <85064.patch.df96e06c5254@nixpkgs.nixlore.dev>
In-Reply-To: <85064@nixpkgs.nixlore.dev>
References: <85064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85064/commits/df96e06c5254266af8514571ce98ee930361fe5b
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/exa/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/misc/exa/default.nix b/pkgs/tools/misc/exa/default.nix
index acfbe6bb63c5..206a1d12ec68 100644
--- a/pkgs/tools/misc/exa/default.nix
+++ b/pkgs/tools/misc/exa/default.nix
@@ -18,6 +18,13 @@ buildRustPackage rec {
   };
 
   patches = [
+    (fetchpatch {
+      # https://github.com/ogham/exa/pull/516
+      name = "include-symlinks-to-dirs-when-grouping-dirs";
+      url = "https://github.com/ogham/exa/pull/516/commits/69a7e53ee3ef664d575a4047af3c2a7cca2095ee.patch";
+      sha256 = "0553n1vh1dmlq60b86zi6azmfdad7p940gwcc3d3aav37v1bbqgj";
+    })
+
     (fetchpatch {
       # https://github.com/ogham/exa/pull/584
       name = "fix-panic-on-broken-symlink-in-git-repository.patch";
