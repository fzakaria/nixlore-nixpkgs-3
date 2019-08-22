From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dynomite: init at 0.6.15
Date: Thu, 22 Aug 2019 11:06:48 +0000
Message-ID: <67243.patch.fb177879b3dd@nixpkgs.nixlore.dev>
In-Reply-To: <67243@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243/commits/fb177879b3dd7949422f8cf36174956fdf97ea4d
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dynomite/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/dynomite/default.nix

diff --git a/pkgs/servers/dynomite/default.nix b/pkgs/servers/dynomite/default.nix
new file mode 100644
index 000000000000..e9dcd86624cf
--- /dev/null
+++ b/pkgs/servers/dynomite/default.nix
@@ -0,0 +1,28 @@
+{ fetchFromGitHub, stdenv, autoreconfHook, libressl, git }:
+stdenv.mkDerivation rec {
+  pname = "dynomite";
+  version = "0.6.15";
+
+  src = fetchFromGitHub {
+    owner = "Scriptkiddi";
+    repo = "dynomite";
+    rev = "v${version}";
+    sha256 = "1m2w7xfcapjx32265cnvysk4c03ns206bsg2l153vhb8r5lqn40c";
+  };
+
+  buildInputs = [ libressl ];
+  nativeBuildInputs = [ autoreconfHook git ];
+  NIX_CFLAGS_COMPILE = [
+    "-Wformat"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A generic dynamo implementation for different k-v storage engines";
+    homepage = "https://github.com/Netflix/dynomite";
+    platforms = platforms.linux;
+    # checking build system type... config/config.guess: unable to guess system type
+    broken = stdenv.hostPlatform.isAarch64;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ Scriptkiddi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b04910b5ac1..8de51e991ae3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15604,6 +15604,8 @@ in
 
   dspam = callPackage ../servers/mail/dspam { };
 
+  dynomite = callPackage ../servers/dynomite { };
+
   engelsystem = callPackage ../servers/web-apps/engelsystem { };
 
   etcd = callPackage ../servers/etcd { };
