From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add build support for building swift packages with deps.
Date: Wed, 25 Jan 2017 16:39:18 +0000
Message-ID: <22138.patch.4485a805ab6d@nixpkgs.nixlore.dev>
In-Reply-To: <22138@nixpkgs.nixlore.dev>
References: <22138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22138/commits/4485a805ab6dbcd092fc80908f1b716717a7b800
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Demonstrate/test this with an example project.
---
 pkgs/build-support/swift/default.nix         | 43 ++++++++++++
 pkgs/build-support/swift/fetchswift.nix      | 70 ++++++++++++++++++++
 pkgs/development/compilers/swift/example.nix | 16 +++++
 pkgs/top-level/all-packages.nix              |  2 +
 4 files changed, 131 insertions(+)
 create mode 100644 pkgs/build-support/swift/default.nix
 create mode 100644 pkgs/build-support/swift/fetchswift.nix
 create mode 100644 pkgs/development/compilers/swift/example.nix

diff --git a/pkgs/build-support/swift/default.nix b/pkgs/build-support/swift/default.nix
new file mode 100644
index 000000000000..2e6215e392a7
--- /dev/null
+++ b/pkgs/build-support/swift/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, cacert, git, jq, swift }:
+
+{ name, depsSha256
+, src
+, buildInputs ? []
+, buildCfg ? "release" # (or "debug")
+, ... } @ args:
+
+let
+  fetchDeps = import ./fetchswift.nix {
+    inherit stdenv cacert git swift jq;
+  };
+
+  srcWithDeps = fetchDeps {
+    inherit name src;
+    sha256 = depsSha256;
+  };
+
+in stdenv.mkDerivation (args // {
+  src = srcWithDeps;
+
+  buildInputs = [ swift ] ++ buildInputs;
+
+  buildPhase = args.buildPhase or ''
+    echo "Running swift build -c ${buildCfg}"
+    swift build -c ${buildCfg}
+  '';
+
+  # I think this will use debug confdiguration? Not sure
+  checkPhase = args.checkPhase or ''
+    echo "Running swift test"
+    swift test
+  '';
+
+  doCheck = args.doCheck or true;
+
+  installPhase = args.installPhase or ''
+    mkdir -p $out/bin
+    for f in $(find .build/${buildCfg} -maxdepth 1 -type f -executable); do
+      cp $f $out/bin
+    done
+  '';
+})
diff --git a/pkgs/build-support/swift/fetchswift.nix b/pkgs/build-support/swift/fetchswift.nix
new file mode 100644
index 000000000000..99ab597ef1c8
--- /dev/null
+++ b/pkgs/build-support/swift/fetchswift.nix
@@ -0,0 +1,70 @@
+{ stdenv, cacert, git, swift, jq }:
+{ name, src, sha256 }:
+
+stdenv.mkDerivation {
+  name = "${name}-fetch";
+
+  buildInputs = [ swift git cacert jq ];
+  inherit src;
+
+  buildPhase = ''
+    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+
+    swift package -v fetch
+
+    while IFS= read -r -d ''$'\0' i; do
+      repo=''${i##*/}
+      name=''${repo%%-[0-9-]*}
+
+      # Lookup URL (maybe just check git remote info?)
+      url=$(jq <.build/repositories/checkouts-state.json '.repositories|.[]|select(.handle.subpath==$path)|.handle.repositoryURL' --arg path "$repo" -jcM)
+      echo "URL=$url"
+      # And use this to get name of the package
+      pkg=$(jq <Package.pins '.pins|.[]|select(.repositoryURL==$url)|.package' --arg url "$url" -jcM)
+
+      # Pretend we want to use local version of this dep
+      echo "Found dep: $repo -> $name \"$pkg\""
+      swift package edit $pkg --branch imaginary-branch
+
+      # rename repo -> name to workaround the use of unstable hash
+      # (Is this done concurrently with 'find'? Seems bad...)
+      mv .build/repositories/$repo .build/repositories/$name
+      mv .build/checkouts/$repo .build/checkouts/$name
+
+      sed -i "s,$repo,$name,g" .build/workspace-state.json .build/repositories/checkouts-state.json
+
+      # Nuke all git information
+      rm Packages/$pkg/.git -rf
+      rm .build/repositories/$name -rf
+      mkdir .build/repositories/$name
+      rm .build/checkouts/$name/.git -rf
+    done < <(find .build/repositories -type d -maxdepth 1 -mindepth 1 -print0)
+
+    # Massage json files into deterministic goodness
+    cp .build/workspace-state.json workspace-state.json
+    jq <workspace-state.json '.dependencies|=sort_by(.repositoryURL)' -cMS > .build/workspace-state.json
+    rm workspace-state.json
+
+    # TODO: This might not exist
+    cp .build/repositories/checkouts-state.json checkouts-state.json
+    jq <checkouts-state.json '.repositories|=sort_by(.key)' -cMS > .build/repositories/checkouts-state.json
+    rm checkouts-state.json
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -ar .build ./* $out/
+
+    # XXX: provide some debugging output to see find out why we are seeing
+    # sporadic hash mismatches
+    find $out ! -type f
+    find $out -type f -exec sha256sum {} +
+  '';
+
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = sha256;
+
+  impureEnvVars = stdenv.lib.fetchers.proxyImpureEnvVars;
+  preferLocalBuild = true;
+}
diff --git a/pkgs/development/compilers/swift/example.nix b/pkgs/development/compilers/swift/example.nix
new file mode 100644
index 000000000000..07d30c40906b
--- /dev/null
+++ b/pkgs/development/compilers/swift/example.nix
@@ -0,0 +1,16 @@
+{ fetchFromGitHub, buildSwiftPackage }:
+
+buildSwiftPackage {
+  name = "example-package-dealer";
+
+  src = fetchFromGitHub {
+    owner = "apple";
+    repo = "example-package-dealer";
+    rev = "ca261c5a07d3d9748815697faf0f0394bbab8747";
+    sha256 = "137iivdfpbrcx62kc0132ixsw1mqsbhwvbix3gl2pxyy7ffyi20j";
+  };
+
+  doCheck = false; # (there are no tests)
+
+  depsSha256 = "12m9ga30lax95mkl2nf7v3pxdmll119vfqclnij978h3yc68c4ky";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4ebc8230467..fc9db2568ea7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5435,6 +5435,8 @@ in
   metaBuildEnv = callPackage ../development/compilers/meta-environment/meta-build-env { };
 
   swift = callPackage ../development/compilers/swift { };
+  buildSwiftPackage = callPackage ../build-support/swift { };
+  swift-example-package-dealer = callPackage ../development/compilers/swift/example.nix { };
 
   swiProlog = callPackage ../development/compilers/swi-prolog { };
 
