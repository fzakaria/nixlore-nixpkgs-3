From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Thu, 21 May 2020 07:19:34 +0000
Message-ID: <88488.patch.11d2fed0340a@nixpkgs.nixlore.dev>
In-Reply-To: <88488@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488/commits/11d2fed0340aeae4429d235884eb7bc197d94770
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/manual-nixos.yml   | 19 +++++++++++++++++++
 .github/workflows/manual-nixpkgs.yml | 19 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 .github/workflows/manual-nixos.yml
 create mode 100644 .github/workflows/manual-nixpkgs.yml

diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
new file mode 100644
index 000000000000..b28e1f98995d
--- /dev/null
+++ b/.github/workflows/manual-nixos.yml
@@ -0,0 +1,19 @@
+name: "Build NixOS manual"
+
+on:
+  pull_request_target:
+    paths:
+      - 'nixos/**'
+
+jobs:
+  nixos:
+    runs-on: ubuntu-latest
+    steps:
+      - uses: actions/checkout@v2
+      - uses: cachix/install-nix-action@v11
+      - uses: cachix/cachix-action@v6
+        with:
+          name: nixpkgs-ci
+          signingKey: '${{ secrets.CACHIX_SIGNING_KEY }}'
+      - name: Building NixOS manual
+        run: nix-build nixos/release.nix -A manual.x86_64-linux
diff --git a/.github/workflows/manual-nixpkgs.yml b/.github/workflows/manual-nixpkgs.yml
new file mode 100644
index 000000000000..05b29b107523
--- /dev/null
+++ b/.github/workflows/manual-nixpkgs.yml
@@ -0,0 +1,19 @@
+name: "Build Nixpkgs manual"
+
+on:
+  pull_request_target:
+    paths:
+      - 'doc/**'
+
+jobs:
+  nixpkgs:
+    runs-on: ubuntu-latest
+    steps:
+      - uses: actions/checkout@v2
+      - uses: cachix/install-nix-action@v11
+      - uses: cachix/cachix-action@v6
+        with:
+          name: nixpkgs-ci
+          signingKey: '${{ secrets.CACHIX_SIGNING_KEY }}'
+      - name: Building Nixpkgs manual
+        run: nix-build pkgs/top-level/release.nix -A manual
