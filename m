From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildkite-agent3: 3.4.0 -> 3.8.2
Date: Mon, 21 Jan 2019 16:47:33 +0000
Message-ID: <54430.patch.86b8715fa8f6@nixpkgs.nixlore.dev>
In-Reply-To: <54430@nixpkgs.nixlore.dev>
References: <54430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54430/commits/86b8715fa8f66a176dcedeba99b147b2d4b876f3
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/buildkite-agent/3.x.nix      | 4 ++--
 .../tools/continuous-integration/buildkite-agent/generic.nix  | 4 ----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/buildkite-agent/3.x.nix b/pkgs/development/tools/continuous-integration/buildkite-agent/3.x.nix
index c2fa9ccf96d2..882cf2b1b60c 100644
--- a/pkgs/development/tools/continuous-integration/buildkite-agent/3.x.nix
+++ b/pkgs/development/tools/continuous-integration/buildkite-agent/3.x.nix
@@ -5,9 +5,9 @@ callPackage ./generic.nix (args // rec {
     owner = "buildkite";
     repo = "agent";
     rev = "v${version}";
-    sha256 = "0g7d8p8dh7a1ip8qxax12q25xrkig59lmq737zdlds2wxadpmk70";
+    sha256 = "0ydzpfhp9nmpnmigzsg5yq2llfhbmqgrcignnk6qpykrrinv6pry";
   };
-  version = "3.4.0";
+  version = "3.8.2";
   hasBootstrapScript = false;
   postPatch = ''
     substituteInPlace bootstrap/shell/shell.go --replace /bin/bash ${bash}/bin/bash
diff --git a/pkgs/development/tools/continuous-integration/buildkite-agent/generic.nix b/pkgs/development/tools/continuous-integration/buildkite-agent/generic.nix
index 13c87dfbae10..ba0be89abf3d 100644
--- a/pkgs/development/tools/continuous-integration/buildkite-agent/generic.nix
+++ b/pkgs/development/tools/continuous-integration/buildkite-agent/generic.nix
@@ -11,10 +11,6 @@ buildGoPackage {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  # on Linux, the TMPDIR is /build which is the same prefix as this package
-  # remove once #35068 is merged
-  noAuditTmpdir = stdenv.isLinux;
-
   postInstall = ''
     ${stdenv.lib.optionalString hasBootstrapScript ''
     # Install bootstrap.sh
