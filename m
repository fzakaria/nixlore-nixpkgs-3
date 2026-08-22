From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] bun: fix standalone compilation on Darwin
Date: Sat, 22 Aug 2026 12:53:45 +0000
Message-ID: <555390.patch.375efe67d82a@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/375efe67d82a3c4f54869e6bca28c18d6d4aa91c
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125345.aydqWx5OLn-ubICcwdP9aMcBY5XZB_A--DXmFSvO4Xk@z>

Apply Bun's __DATA_DIRTY segment workaround to native Darwin builds. This
keeps __BUN immediately before __LINKEDIT so standalone module graphs larger
than 16 KiB do not fail with OverlappingSegments.

https://github.com/oven-sh/bun/issues/40107

Assisted-by: pi (GPT-5.6 Sol)
---
 .../fix-darwin-standalone-segment-order.patch      | 14 ++++++++++++++
 pkgs/by-name/bu/bun-unwrapped/package.nix          |  4 ++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/fix-darwin-standalone-segment-order.patch

diff --git a/pkgs/by-name/bu/bun-unwrapped/fix-darwin-standalone-segment-order.patch b/pkgs/by-name/bu/bun-unwrapped/fix-darwin-standalone-segment-order.patch
new file mode 100644
index 000000000000..e32bdf5e7e60
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/fix-darwin-standalone-segment-order.patch
@@ -0,0 +1,14 @@
+diff --git a/scripts/build/flags.ts b/scripts/build/flags.ts
+--- a/scripts/build/flags.ts
++++ b/scripts/build/flags.ts
+@@ -1067,8 +1067,8 @@ export const linkerFlags: BuildFlag[] = [
+     // holds a single 8-byte JSC::SourceProfiler hook and is only meaningful
+     // as a dyld-shared-cache page-grouping hint, which executables don't use.
+     flag: "-Wl,-rename_segment,__DATA_DIRTY,__DATA",
+-    when: c => c.darwin && c.crossTarget !== undefined,
+-    desc: "macOS cross-link: keep __BUN as the last content segment so `bun build --compile` can grow it",
++    when: c => c.darwin,
++    desc: "macOS: keep __BUN as the last content segment so `bun build --compile` can grow it",
+   },
+   {
+     // Identical-code folding, on top of -dead_strip: dead_strip removes
diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index e8c2a8b38b88..5a365df5f729 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -216,6 +216,10 @@ stdenv.mkDerivation {
 
     # Build only the WebKit libraries linked into Bun from the pinned source.
     ./build-webkit-from-source.patch
+
+    # Keep the standalone graph segment last when linking natively on Darwin.
+    # https://github.com/oven-sh/bun/issues/40107
+    ./fix-darwin-standalone-segment-order.patch
   ];
 
   # Bun 1.4.0 accepts only LLVM 21.1.x. Recheck this pin when updating Bun.
