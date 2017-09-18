From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.hsjon-to-gantt: init at 2017-09-18
Date: Mon, 18 Sep 2017 09:12:29 +0000
Message-ID: <29524.patch.9e13156ab9cd@nixpkgs.nixlore.dev>
In-Reply-To: <29524@nixpkgs.nixlore.dev>
References: <29524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29524/commits/9e13156ab9cd08c8e9d22560d4324a756f395170
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94312b6d40ce..1a780156d5cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -177,6 +177,30 @@ in {
     hdf5 = pkgs.hdf5;
   };
 
+  hjson_to_gantt = buildPythonPackage rec {
+    name = "hjson_to_gantt-${version}";
+    version = "06bf91b9a1c80148da4597c35d2ef52af873dc4d";
+
+    src = fetchFromGitHub {
+      owner = "lowRISC";
+      repo = "hjson_to_gantt";
+      rev = version;
+      sha256 = "1skxnwq0379vc26h16cfp3gprcnx333a97g0v89zy6mr03a9sw0r";
+    };
+
+    phases = [ "unpackPhase" "installPhase" ];
+
+    installPhase = ''
+      mkdir -p $out/bin
+      cp hjson_to_gantt $out/bin/
+      chmod +x $out/bin/hjson_to_gantt
+    '';
+
+    doCheck = false;
+
+    buildInputs = with self; [ hjson fuzzyfinder ];
+  };
+
   h5py-mpi = self.h5py.override {
     hdf5 = pkgs.hdf5-mpi;
   };
