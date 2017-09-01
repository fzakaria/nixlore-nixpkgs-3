From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitea: init at 1.1.3
Date: Fri, 01 Sep 2017 14:35:24 +0000
Message-ID: <28851.patch.1d2d799056ef@nixpkgs.nixlore.dev>
In-Reply-To: <28851@nixpkgs.nixlore.dev>
References: <28851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28851/commits/1d2d799056ef17f6b8979a89d77f7d5ba729e20c
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitea/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/applications/version-management/gitea/default.nix

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
new file mode 100644
index 000000000000..02545b0af527
--- /dev/null
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, lib, buildGoPackage, fetchFromGitHub, makeWrapper
+, git, coreutils, bash, gzip, openssh
+, sqliteSupport ? true
+}:
+
+buildGoPackage rec {
+  name = "gitea-${version}";
+  version = "1.1.3";
+
+  meta = {
+    description = "Gitea is a painless self-hosted Git service";
+    homepage = "https://gitea.io";
+    license = stdenv.lib.licenses.mit;
+  };
+
+  src = fetchFromGitHub {
+    owner = "go-gitea";
+    repo = "gitea";
+    rev = "v${version}";
+    sha256 = "0lmki6z80b3lny8gqfz1qiwmx68bb2gzkfdzv9xynixp3pyj1zfc";
+  };
+
+  goPackagePath = "code.gitea.io/gitea";
+
+  patchPhase = ''
+    substituteInPlace models/repo.go \
+      --replace '#!/usr/bin/env' '#!${coreutils}/bin/env'
+    substituteInPlace models/migrations/v19.go \
+      --replace '#!/usr/bin/env' '#!${coreutils}/bin/env'
+    substituteInPlace  models/migrations/v22.go \
+      --replace '#!/usr/bin/env' '#!${coreutils}/bin/env'
+  '';
+
+  buildInputs = [ makeWrapper ];
+
+  buildFlags = stdenv.lib.optionalString sqliteSupport "-tags sqlite";
+
+  outputs = [ "bin" "out" "data" ];
+
+  postInstall = ''
+    mkdir -p $data/conf
+    cp -R $src/options/locale $data/conf
+    cp -R $src/{public,templates} $data
+
+    wrapProgram $bin/bin/gitea \
+      --prefix PATH : ${stdenv.lib.makeBinPath [ bash git gzip openssh ]} \
+      --run 'export GITEA_WORK_DIR=''${GITEA_WORK_DIR:-$PWD}' \
+      --run 'mkdir -p "$GITEA_WORK_DIR" && cd "$GITEA_WORK_DIR"' \
+      --run "ln -fs $data/{conf,public,templates} ."
+  '';
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 890d69d4f0b6..aa15036cab62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2162,6 +2162,8 @@ with pkgs;
 
   git-up = callPackage ../applications/version-management/git-up { };
 
+  gitea = callPackage ../applications/version-management/gitea { };
+
   gitfs = callPackage ../tools/filesystems/gitfs { };
 
   gitinspector = callPackage ../applications/version-management/gitinspector { };
