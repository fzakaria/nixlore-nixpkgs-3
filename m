From: "Matthew O'Gorman" <mog@rldn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalyr: init at git-20190628
Date: Sun, 14 Jul 2019 06:44:54 +0000
Message-ID: <64721.patch.a8d5f7a26e49@nixpkgs.nixlore.dev>
In-Reply-To: <64721@nixpkgs.nixlore.dev>
References: <64721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64721/commits/a8d5f7a26e497d36f2c7c63d700f5b685b51f2d4
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scalyr/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/scalyr/default.nix

diff --git a/pkgs/development/python-modules/scalyr/default.nix b/pkgs/development/python-modules/scalyr/default.nix
new file mode 100644
index 000000000000..789b40e6bdf3
--- /dev/null
+++ b/pkgs/development/python-modules/scalyr/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, python }:
+
+stdenv.mkDerivation rec {
+  pname = "scalyr";
+  version = "git-20190628";
+
+  src = fetchFromGitHub {
+    owner = "scalyr";
+    repo = "scalyr-tool";
+    rev = "9f6e6e7ddb6db3c19614e315f46d042852722a08"; # not tagged in repository
+    sha256 = "1a90wwkisrpaqwd0pl88czgqdpjxig8j1m9yscyz9cx2n324zhbp";
+  };
+
+  dontBuild = true;
+  
+  buildInputs = [ python ];
+
+  installPhase = ''
+    mkdir -p "$out/bin/"
+    cp scalyr $out/bin/
+    chmod +x $out/bin/scalyr
+  '';
+
+  meta = with lib; {
+    description = "CLI tool for scalyr service";
+    homepage = "https://github.com/scalyr/scalyr-tool";
+    license = licenses.asl20;
+    maintainers = [ maintainers.mog ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b68624dedec9..247d8aee505d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2487,6 +2487,8 @@ in {
 
   samplerate = callPackage ../development/python-modules/samplerate { };
 
+  scalyr = callPackage ../development/python-modules/scalyr { };
+
   ssdeep = callPackage ../development/python-modules/ssdeep { };
 
   ssdp = callPackage ../development/python-modules/ssdp { };
