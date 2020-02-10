From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] pmix: init at 3.1.4
Date: Mon, 10 Feb 2020 22:31:13 +0000
Message-ID: <79771.patch.e9c466279016@nixpkgs.nixlore.dev>
In-Reply-To: <79771@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771/commits/e9c466279016e220adae0c9f152c416397abc24b
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pmix/default.nix | 37 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/pmix/default.nix

diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix
new file mode 100644
index 000000000000..27dd271326b0
--- /dev/null
+++ b/pkgs/development/libraries/pmix/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchurl, buildEnv, hwloc, libevent }:
+
+let
+
+  version = "3.1.4";
+
+  libevent-comb = buildEnv{
+    inherit (libevent.out) name;
+    paths = [ libevent.dev libevent.out ];
+  };
+
+in stdenv.mkDerivation rec {
+  pname = "pmix";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/openpmix/openpmix/releases/download/v${version}/${pname}-${version}.tar.bz2";
+    sha256 = "1q4y18yq7w4mqcmvmazhbgzw6kr4ndxz8m35avbcgdv4fzznwbwq";
+  };
+
+  buildInputs = with stdenv; [ libevent-comb hwloc ];
+
+  configureFlags = with stdenv; [
+    "--with-libevent=${libevent-comb}"
+    "--with-hwloc=${hwloc.dev}"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://pmix.org;
+    description = "Open source PMIx implementation";
+    maintainers = with maintainers; [ ikervagyok ];
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c142addd85d0..8fdaf2a9c5ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5984,6 +5984,8 @@ in
 
   openmpi = callPackage ../development/libraries/openmpi { };
 
+  pmix = callPackage ../development/libraries/pmix { };
+
   ucx = callPackage ../development/libraries/ucx { };
 
   openmodelica = callPackage ../applications/science/misc/openmodelica { };
