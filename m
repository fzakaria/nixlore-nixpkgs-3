From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libheif: add patch for CVE-2019-11471
Date: Fri, 24 May 2019 21:14:24 +0000
Message-ID: <62024.patch.75f610938ece@nixpkgs.nixlore.dev>
In-Reply-To: <62024@nixpkgs.nixlore.dev>
References: <62024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62024/commits/75f610938ece97a6a67b490f379f83ca6b179e73
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libheif/1.3.2-CVE-2019-11471.patch  | 15 +++++++++++++++
 pkgs/development/libraries/libheif/default.nix    |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/libheif/1.3.2-CVE-2019-11471.patch

diff --git a/pkgs/development/libraries/libheif/1.3.2-CVE-2019-11471.patch b/pkgs/development/libraries/libheif/1.3.2-CVE-2019-11471.patch
new file mode 100644
index 000000000000..cc597b78a4ff
--- /dev/null
+++ b/pkgs/development/libraries/libheif/1.3.2-CVE-2019-11471.patch
@@ -0,0 +1,15 @@
+Adapted from upstream commit 995a4283d8ed2d0d2c1ceb1a577b993df2f0e014
+--- a/libheif/heif_context.cc
++++ b/libheif/heif_context.cc
+@@ -566,6 +566,11 @@
+           image->set_is_alpha_channel_of(refs[0]);
+ 
+           auto master_iter = m_all_images.find(refs[0]);
++          if (master_iter == m_all_images.end()) {
++            return Error(heif_error_Invalid_input,
++                         heif_suberror_Nonexisting_item_referenced,
++                         "Non-existing alpha image referenced");
++          }
+           master_iter->second->set_alpha_channel(image);
+         }
+
diff --git a/pkgs/development/libraries/libheif/default.nix b/pkgs/development/libraries/libheif/default.nix
index 25cee4ef8daa..ce7c35d96715 100644
--- a/pkgs/development/libraries/libheif/default.nix
+++ b/pkgs/development/libraries/libheif/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "0hk8mzig2kp5f94j4jwqxzjrm7ffk16ffvxl92rf0afsh6vgnz7w";
   };
 
+  patches = [ ./1.3.2-CVE-2019-11471.patch ];
+
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
   buildInputs = [ libde265 x265 libpng libjpeg ];
 
