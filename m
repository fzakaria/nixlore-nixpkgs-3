From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] drone: init at 0.5-20160813
Date: Sun, 14 Aug 2016 07:39:05 +0000
Message-ID: <17726.patch.a1a360b46411@nixpkgs.nixlore.dev>
In-Reply-To: <17726@nixpkgs.nixlore.dev>
References: <17726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17726/commits/a1a360b464110a59e231c94c5fd2846b5a84d789
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/drone/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/tools/continuous-integration/drone/default.nix

diff --git a/pkgs/development/tools/continuous-integration/drone/default.nix b/pkgs/development/tools/continuous-integration/drone/default.nix
new file mode 100644
index 000000000000..3569f8215dac
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/drone/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, buildGoPackage, go-bindata, go-bindata-assetfs }:
+
+buildGoPackage rec {
+  name = "drone.io-${version}";
+  version = "0.5-20160813-${stdenv.lib.strings.substring 0 7 revision}";
+  revision = "e82ddd002276deb1741eca5345260ff1c2059abb";
+  goPackagePath = "github.com/drone/drone";
+
+  extraSrcs = [ 
+    {
+      goPackagePath = "github.com/drone/drone-ui";
+      src = fetchFromGitHub {
+        owner = "drone";
+        repo = "drone-ui";
+        rev = "43bdae89a59c4d26e24f80f65748b9f78f1df0a9";
+        sha256 = "0k0kg07nkk595yk10n1fym3x8wlgn34n3f4mb237gqp8hhlnp5ra";
+      };
+    }
+  ];
+  nativeBuildInputs = [ go-bindata go-bindata-assetfs ];
+
+  preBuild = ''
+    go generate github.com/drone/drone/server/template
+    go generate github.com/drone/drone/store/datastore/ddl
+  '';
+
+  src = fetchFromGitHub {
+    owner = "drone";
+    repo = "drone";
+    rev = revision;
+    sha256 = "11ld8dzjn4g7wbfm4xqr3ih2dqaqqa8rdnw7m7d3sd78w7r7s3gs";
+  };
+
+  meta = with stdenv.lib; {
+    maintainer = with maintainers; [ avnik ];
+    license = licenses.asl20;
+    description = "Continuous Integration platform built on container technology";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9185892f4be..3e1a714695bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1430,6 +1430,8 @@ in
 
   driftnet = callPackage ../tools/networking/driftnet {};
 
+  drone = callPackage ../development/tools/continuous-integration/drone { };
+
   dropbear = callPackage ../tools/networking/dropbear { };
 
   dtach = callPackage ../tools/misc/dtach { };
