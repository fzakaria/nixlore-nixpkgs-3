From: "Judson" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Working Cockroach v1.0.2
Date: Sat, 17 Jun 2017 22:04:26 +0000
Message-ID: <26679.patch.776f6b9631f6@nixpkgs.nixlore.dev>
In-Reply-To: <26679@nixpkgs.nixlore.dev>
References: <26679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26679/commits/776f6b9631f6f6ecde87ac7c62b7d4b2347dea31
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/cockroachdb/default.nix  | 13 ++--
 pkgs/servers/sql/cockroachdb/gopath.patch | 13 ----
 pkgs/servers/sql/cockroachdb/nix.patch    | 74 +++++++++++++++++++++++
 3 files changed, 81 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/servers/sql/cockroachdb/gopath.patch
 create mode 100644 pkgs/servers/sql/cockroachdb/nix.patch

diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
index bd87639d2e53..0c42dbf89731 100644
--- a/pkgs/servers/sql/cockroachdb/default.nix
+++ b/pkgs/servers/sql/cockroachdb/default.nix
@@ -13,19 +13,20 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  buildRev = "9e3606bd2863ce7a460fd0c842414673d62f0533";
+
   buildInputs = [ gcc jemalloc protobuf go which cmake git ];
 
-  patches = [./gopath.patch];
+  patches = [./nix.patch];
 
+  dontMakeSourcesWritable = true;
+  sourceRoot = "./src/github.com/cockroachdb/cockroach";
   postUnpack = ''
-    mkdir src pkg
+    mkdir -p src/github.com/cockroachdb/ pkg
     chmod -R u+w src
     chmod -R u+w cockroach-${version}-src
-    mv cockroach-${version}-src src
-    chmod -R u+w src/cockroach-${version}-src
+    mv cockroach-${version}-src src/github.com/cockroachdb/cockroach
   '';
-  sourceRoot = "./src/cockroach-${version}-src";
-  dontMakeSourcesWritable = true;
 
   buildPhase = ''
     export GOPATH=$NIX_BUILD_TOP
diff --git a/pkgs/servers/sql/cockroachdb/gopath.patch b/pkgs/servers/sql/cockroachdb/gopath.patch
deleted file mode 100644
index 5501a80a4f68..000000000000
--- a/pkgs/servers/sql/cockroachdb/gopath.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/build/common.mk b/build/common.mk
-index ac8fb0841..97ea9bc4f 100644
---- a/build/common.mk
-+++ b/build/common.mk
-@@ -32,7 +32,7 @@ PKG_ROOT := $(REPO_ROOT)/pkg
- UI_ROOT  := $(PKG_ROOT)/ui
-
- # Ensure we have an unambiguous GOPATH.
--export GOPATH := $(realpath $(ORG_ROOT)/../../..)
-+#export GOPATH := $(realpath $(ORG_ROOT)/../../..)
- #                                       ^  ^  ^~ GOPATH
- #                                       |  |~ GOPATH/src
- #                                       |~ GOPATH/src/github.com
diff --git a/pkgs/servers/sql/cockroachdb/nix.patch b/pkgs/servers/sql/cockroachdb/nix.patch
new file mode 100644
index 000000000000..599aeb0fb85b
--- /dev/null
+++ b/pkgs/servers/sql/cockroachdb/nix.patch
@@ -0,0 +1,74 @@
+diff --git a/Makefile b/Makefile
+index 3d71996bc..a5e720c44 100644
+--- a/Makefile
++++ b/Makefile
+@@ -114,16 +114,16 @@ build buildoss: BUILDMODE = build -i -o cockroach$(SUFFIX)$$($(XGO) env GOEXE)
+ 
+ # The build.utcTime format must remain in sync with TimeFormat in pkg/build/info.go.
+ build buildoss install: override LINKFLAGS += \
+-	-X "github.com/cockroachdb/cockroach/pkg/build.tag=$(shell cat .buildinfo/tag)" \
+-	-X "github.com/cockroachdb/cockroach/pkg/build.utcTime=$(shell date -u '+%Y/%m/%d %H:%M:%S')" \
+-	-X "github.com/cockroachdb/cockroach/pkg/build.rev=$(shell cat .buildinfo/rev)"
++	-X "github.com/cockroachdb/cockroach/pkg/build.tag=$$version" \
++	-X "github.com/cockroachdb/cockroach/pkg/build.utcTime='70/01/01\ Jan:01:0'" \
++	-X "github.com/cockroachdb/cockroach/pkg/build.rev=$$buildRev"
+ 
+ # Note: We pass `-v` to `go build` and `go test -i` so that warnings
+ # from the linker aren't suppressed. The usage of `-v` also shows when
+ # dependencies are rebuilt which is useful when switching between
+ # normal and race test builds.
+ .PHONY: build buildoss install
+-build buildoss install: $(C_LIBS) $(CGO_FLAGS_FILES) $(BOOTSTRAP_TARGET) .buildinfo/tag .buildinfo/rev
++build buildoss install: $(C_LIBS) $(CGO_FLAGS_FILES) $(BOOTSTRAP_TARGET)
+ 	 $(XGO) $(BUILDMODE) -v $(GOFLAGS) -tags '$(TAGS)' -ldflags '$(LINKFLAGS)' $(BUILDTARGET)
+ 
+ .PHONY: start
+@@ -264,24 +264,7 @@ $(ARCHIVE): $(ARCHIVE).tmp
+ # TODO(benesch): Make this recipe use `git ls-files --recurse-submodules`
+ # instead of scripts/ls-files.sh once Git v2.11 is widely deployed.
+ .INTERMEDIATE: $(ARCHIVE).tmp
+-$(ARCHIVE).tmp: ARCHIVE_BASE = cockroach-$(shell cat .buildinfo/tag)
+-$(ARCHIVE).tmp: .buildinfo/tag .buildinfo/rev
++$(ARCHIVE).tmp: ARCHIVE_BASE = cockroach-$$version
++$(ARCHIVE).tmp:
+ 	scripts/ls-files.sh | $(TAR) -cf $@ -T - $(TAR_XFORM_FLAG),^,$(ARCHIVE_BASE)/src/github.com/cockroachdb/cockroach/, $^
+ 	(cd build/archive/contents && $(TAR) -rf ../../../$@ $(TAR_XFORM_FLAG),^,$(ARCHIVE_BASE)/, *)
+-
+-.buildinfo:
+-	@mkdir -p $@
+-
+-.buildinfo/tag: | .buildinfo
+-	@{ git describe --tags --exact-match 2> /dev/null || git rev-parse --short HEAD; } | tr -d \\n > $@
+-	@git diff-index --quiet HEAD || echo -dirty >> $@
+-
+-.buildinfo/rev: | .buildinfo
+-	@git rev-parse HEAD > $@
+-
+-ifneq ($(GIT_DIR),)
+-# If we're in a Git checkout, we update the buildinfo information on every build
+-# to keep it up-to-date.
+-.buildinfo/tag: .ALWAYS_REBUILD
+-.buildinfo/rev: .ALWAYS_REBUILD
+-endif
+diff --git a/build/common.mk b/build/common.mk
+index ac8fb0841..647b0917d 100644
+--- a/build/common.mk
++++ b/build/common.mk
+@@ -32,7 +32,7 @@ PKG_ROOT := $(REPO_ROOT)/pkg
+ UI_ROOT  := $(PKG_ROOT)/ui
+ 
+ # Ensure we have an unambiguous GOPATH.
+-export GOPATH := $(realpath $(ORG_ROOT)/../../..)
++#export GOPATH := $(realpath $(ORG_ROOT)/../../..)
+ #                                       ^  ^  ^~ GOPATH
+ #                                       |  |~ GOPATH/src
+ #                                       |~ GOPATH/src/github.com
+@@ -71,7 +71,7 @@ ifeq ($(SHELL),)
+ $(error bash is required)
+ endif
+ 
+-GIT_DIR := $(shell git rev-parse --git-dir 2> /dev/null)
++#GIT_DIR := $(shell git rev-parse --git-dir 2> /dev/null)
+ 
+ # make-lazy converts a recursive variable, which is evaluated every time it's
+ # referenced, to a lazy variable, which is evaluated only the first time it's
