From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang: add dedicated output for epmd
Date: Tue, 29 Dec 2026 20:49:56 +0000
Message-ID: <609107.patch.3f244de43dfb@nixpkgs.nixlore.dev>
In-Reply-To: <609107@nixpkgs.nixlore.dev>
References: <609107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609107/commits/3f244de43dfbdc6961df046215857c4bbd873310
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shrinks the included closure size with services.epmd significantly.
---
 nixos/modules/services/networking/epmd.nix               | 2 +-
 pkgs/development/interpreters/erlang/generic-builder.nix | 8 ++++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/epmd.nix b/nixos/modules/services/networking/epmd.nix
index 0d92a4586fe4..522c61dca93d 100644
--- a/nixos/modules/services/networking/epmd.nix
+++ b/nixos/modules/services/networking/epmd.nix
@@ -21,7 +21,7 @@ in
         Erlang computations.
       '';
     };
-    package = lib.mkPackageOption pkgs [ "beamPackages" "erlang" ] { };
+    package = lib.mkPackageOption pkgs [ "beamPackages" "erlang" "epmd" ] { };
     listenStream = lib.mkOption {
       type = oneOf [
         str
diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index d320647360d1..4d77b446481d 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -82,6 +82,11 @@ stdenv.mkDerivation {
   pname = "erlang" + optionalString javacSupport "_javac" + optionalString odbcSupport "_odbc";
   inherit version;
 
+  outputs = [
+    "out"
+    "epmd"
+  ];
+
   src = fetchFromGitHub {
     owner = "erlang";
     repo = "otp";
@@ -147,6 +152,9 @@ stdenv.mkDerivation {
 
     wrapProgram $out/lib/erlang/bin/erl --prefix PATH ":" "${runtimePath}"
     wrapProgram $out/lib/erlang/bin/start_erl --prefix PATH ":" "${runtimePath}"
+
+    mkdir -p $epmd/bin
+    cp $out/bin/epmd $epmd/bin/
   '';
 
   passthru = {
