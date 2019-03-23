From: "Pedro Pombeiro" <pombeirp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conan: fix pluginbase version requirement
Date: Sat, 23 Mar 2019 18:25:06 +0000
Message-ID: <58182.patch.ca2e283a28ef@nixpkgs.nixlore.dev>
In-Reply-To: <58182@nixpkgs.nixlore.dev>
References: <58182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58182/commits/ca2e283a28ef362bb8fc30eb20beb02c440b88f6
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/conan/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
index 72d9f631afbc..81b9108930fb 100644
--- a/pkgs/development/tools/build-managers/conan/default.nix
+++ b/pkgs/development/tools/build-managers/conan/default.nix
@@ -63,6 +63,11 @@ in newPython.pkgs.buildPythonApplication rec {
     mkdir -p "$HOME"
   '';
 
+  postPatch = ''
+    substituteInPlace conans/requirements_server.txt \
+      --replace "pluginbase>=0.5, < 1.0" "pluginbase>=0.5"
+  '';
+
   meta = with lib; {
     homepage = https://conan.io;
     description = "Decentralized and portable C/C++ package manager";
