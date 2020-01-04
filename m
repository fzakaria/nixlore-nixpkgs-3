From: "Ryan Peach" <ryan.peach@keysight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added gpup
Date: Sat, 04 Jan 2020 01:41:05 +0000
Message-ID: <76917.patch.ad586c9a061e@nixpkgs.nixlore.dev>
In-Reply-To: <76917@nixpkgs.nixlore.dev>
References: <76917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76917/commits/ad586c9a061e66ad5ce33445238e1d1aaffaded9
X-GitHub-Login: ryanpeach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gpup/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 pkgs/development/tools/gpup/default.nix

diff --git a/pkgs/development/tools/gpup/default.nix b/pkgs/development/tools/gpup/default.nix
new file mode 100644
index 000000000000..5c15b33c3193
--- /dev/null
+++ b/pkgs/development/tools/gpup/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, buildGoPackage, fetchgit }:
+
+buildGoPackage rec {
+  pname = "gpup";
+  version = "1.6.1";
+  rev = "95727c319393a0c7d2add7cc0f454f158989a966";
+
+  goPackagePath = "github.com/int128/gpup";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "int128";
+    repo = "gpup";
+    sha256 = "0nw9z96x1vk0gm09cz1yy2f870hyn4djb02qhn1f24m58s8mshqj";
+  };
+
+}
