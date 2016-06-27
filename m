From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] xcbuild: Make "xcbuild.raw" for original unwrapped
Date: Mon, 27 Jun 2016 01:44:12 +0000
Message-ID: <16540.patch.44ad052c4329@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540/commits/44ad052c4329a6404ad7622b32797059d1db2819
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xcbuild/wrapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
index 1b38c85ceb95..b8e270ea1fff 100644
--- a/pkgs/development/tools/xcbuild/wrapper.nix
+++ b/pkgs/development/tools/xcbuild/wrapper.nix
@@ -60,5 +60,9 @@ stdenv.mkDerivation {
       --set DEVELOPER_DIR "${developer}"
   '';
 
+  passthru = {
+    raw = xcbuild;
+  };
+
   preferLocalBuild = true;
 }
