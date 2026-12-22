From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] router: fix tests in the sandbox
Date: Tue, 22 Dec 2026 10:59:44 +0000
Message-ID: <605948.patch.158ffdda3123@nixpkgs.nixlore.dev>
In-Reply-To: <605948@nixpkgs.nixlore.dev>
References: <605948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605948/commits/158ffdda3123751e1d691febe76604c337d511a5
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/router/package.nix | 47 ++++++++++++++++++++++++++++--
 1 file changed, 45 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/router/package.nix b/pkgs/by-name/ro/router/package.nix
index e87e3f65080a..131dbf0a47be 100644
--- a/pkgs/by-name/ro/router/package.nix
+++ b/pkgs/by-name/ro/router/package.nix
@@ -10,6 +10,8 @@
   elfutils,
   rust-jemalloc-sys,
   zstd,
+  cacert,
+  libredirect,
   nix-update-script,
   testers,
   router,
@@ -42,13 +44,54 @@ rustPlatform.buildRustPackage rec {
     rust-jemalloc-sys
   ];
 
+  nativeCheckInputs = [
+    cacert
+    libredirect.hook
+  ];
+
   # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
   # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
   env.RUSTY_V8_ARCHIVE = callPackage ./librusty_v8.nix { };
 
+  # Creating the router's HTTP client fails without /etc/resolv.conf, which the
+  # sandbox does not provide.
+  preCheck = ''
+    echo "nameserver 127.0.0.1" > resolv.conf
+    export NIX_REDIRECTS="/etc/resolv.conf=$(realpath resolv.conf)"
+
+    # buildRustPackage sets this to an empty string, which overrides the log
+    # filters under test.
+    unset RUST_LOG
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  # The system-configuration crate panics with "Attempted to create a NULL
+  # object." when the sandbox blocks its connection to configd.
+  sandboxProfile = ''
+    (allow mach-lookup (global-name "com.apple.SystemConfiguration.configd"))
+  '';
+
+  # Upstream uses nextest. With cargo test, apollo_metrics_enabled sometimes
+  # hangs.
+  useNextest = true;
+
+  # Exclude apollo-router's integration tests, as many need internet access or
+  # services such as Redis.
   cargoTestFlags = [
-    "--"
-    "--skip=query_planner::tests::missing_typename_and_fragments_in_requires"
+    "--lib"
+    "--test=main" # apollo-federation's integration tests
+  ];
+
+  # nextest does not accept the --skip=<name> form.
+  checkFlags = [
+    "--skip"
+    "query_planner::tests::missing_typename_and_fragments_in_requires"
+    # These query Apollo's demo subgraphs.
+    "--skip"
+    "router::tests::basic_event_stream_test"
+    "--skip"
+    "router::tests::schema_update_test"
   ];
 
   passthru = {
