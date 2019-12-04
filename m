From: "Guillaume Bouchard" <guillaume.bouchard@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bazel: close #70911 by conditionally loading system wide configuration
Date: Wed, 04 Dec 2019 12:04:25 +0000
Message-ID: <74976.patch.1ce0375b2f76@nixpkgs.nixlore.dev>
In-Reply-To: <74976@nixpkgs.nixlore.dev>
References: <74976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74976/commits/1ce0375b2f76976956fe07ee344cdc861a0dca70
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some system may setup global informations (such as bazel cache location)
in /etc/bazel.bazelrc
---
 pkgs/development/tools/build-managers/bazel/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index 6d8eb56bdf33..2be3cac1748d 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -133,6 +133,9 @@ let
       build --override_repository=${remote_java_tools.name}=${remote_java_tools}
       build --distdir=${distDir}
       startup --server_javabase=${runJdk}
+
+      # load default location for the system wide configuration
+      try-import /etc/bazel.bazelrc
     '';
   };
 
