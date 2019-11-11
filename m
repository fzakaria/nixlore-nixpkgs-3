From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos-shell:init at 2015-05-23
Date: Mon, 11 Nov 2019 01:19:53 +0000
Message-ID: <73192.patch.816d5336d841@nixpkgs.nixlore.dev>
In-Reply-To: <73192@nixpkgs.nixlore.dev>
References: <73192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73192/commits/816d5336d8417c5f02e77410c375621cba0a6f4e
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-shell/default.nix                   | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/package-management/nixos-shell/default.nix

diff --git a/pkgs/tools/package-management/nixos-shell/default.nix b/pkgs/tools/package-management/nixos-shell/default.nix
new file mode 100644
index 000000000000..4ddc282b0d09
--- /dev/null
+++ b/pkgs/tools/package-management/nixos-shell/default.nix
@@ -0,0 +1,20 @@
+{stdenv, go, fetchFromGitHub}:
+
+stdenv.mkDerivation rec{
+  pname = "nixos-shell";
+  version = "2015-05-23";
+  src = fetchFromGitHub {
+    owner = "wavewave";
+    repo = pname;
+    fetchSubmodules = true;
+    rev = "1e896190f7971e963efed6c3db45c6783dc9032b";
+    sha256 = "1sjp9vawybiqr4pa6aryqgz17vixnywml17x4maiirw11v4marhb";
+  };
+  buildInputs = [ go ];
+  phases = [ "buildPhase" ];
+  buildPhase =
+    ''
+    mkdir -p $out/bin
+    GOPATH=$src HOME="." go build -o $out/bin/nixos-shell nixos-shell
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fe2129fef67..9dbf9a9d458c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24535,6 +24535,8 @@ in
 
   nixops-dns = callPackage ../tools/package-management/nixops/nixops-dns.nix { };
 
+  nixos-shell = callPackage ../tools/package-management/nixos-shell/default.nix { };
+
   /* Evaluate a NixOS configuration using this evaluation of Nixpkgs.
 
      With this function you can write, for example, a package that
