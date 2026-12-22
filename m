From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cygwin.newlib-cygwin: fix build with GCC 16
Date: Tue, 22 Dec 2026 00:02:22 +0000
Message-ID: <605774.patch.44658f8d2fad@nixpkgs.nixlore.dev>
In-Reply-To: <605774@nixpkgs.nixlore.dev>
References: <605774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605774/commits/44658f8d2fad3e6cf83e2e844baa23c018aae2b3
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/cygwin/newlib-cygwin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
index 511cef4b8aa4..8985c2cac6b0 100644
--- a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
@@ -118,6 +118,9 @@
 
             CXXFLAGS_FOR_TARGET = toString [
               "-Wno-error=register"
+              # Cygwin 3.6 doesn't build with GCC 16's default C++20.
+              "-std=gnu++17"
+              "-Wno-error=unused-but-set-variable"
               libflag
             ];
           };
