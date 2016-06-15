From: =?utf-8?q?Pawe=C5=82_Pacana?= <pawel.pacana@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-agent: 2.1.8 ~> 2.1.13
Date: Wed, 15 Jun 2016 09:53:35 +0000
Message-ID: <16242.patch.f3d202150cd0@nixpkgs.nixlore.dev>
In-Reply-To: <16242@nixpkgs.nixlore.dev>
References: <16242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16242/commits/f3d202150cd0ac594be6c2b0ba962cb871eabcef
X-GitHub-Login: mostlyobvious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/buildkite-agent/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix b/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix
index 166c57a9529d..302026e59cc9 100644
--- a/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, makeWrapper, coreutils, git, openssh, bash, gnused, gnugrep }:
 
 stdenv.mkDerivation rec {
-  version = "2.1.8";
+  version = "2.1.13";
   name = "buildkite-agent-${version}";
   dontBuild = true;
 
   src = fetchurl {
     url = "https://github.com/buildkite/agent/releases/download/v${version}/buildkite-agent-linux-386-${version}.tar.gz";
-    sha256 = "f54ca7da4379180700f5038779a7cbb1cef31d49f4a06c42702d68c34387c242";
+    sha256 = "bd40c2ba37b3b54b875241a32b62190a4cf4c15e2513c573f1626a3ca35c8657";
   };
 
   nativeBuildInputs = [ makeWrapper ];
