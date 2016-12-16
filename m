From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] top-level: Update comment at top of `indices/default.nix` to match new layout
Date: Fri, 16 Dec 2016 15:44:53 +0000
Message-ID: <21209.patch.61926203d5e7@nixpkgs.nixlore.dev>
In-Reply-To: <21209@nixpkgs.nixlore.dev>
References: <21209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21209/commits/61926203d5e79b2045d5b76940126aab9c840c08
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/indices/default.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/indices/default.nix b/pkgs/indices/default.nix
index 1d6305151ca6..e1411cb98b01 100644
--- a/pkgs/indices/default.nix
+++ b/pkgs/indices/default.nix
@@ -1,12 +1,15 @@
-/* This file composes a single bootstrapping stage of the Nix Packages
-   collection. That is, it imports the functions that build the various
-   packages, and calls them with appropriate arguments. The result is a set of
-   all the packages in the Nix Packages collection for some particular platform
-   for some particular stage.
-
-   Default arguments are only provided for bootstrapping
-   arguments. Normal users should not import this directly but instead
-   import `pkgs/default.nix` or `default.nix`. */
+/* This file composes all package indices into a single unified collection.
+   Each index, in turn, imports the functions that build the various packages,
+   and calls them with appropriate arguments. The result is a set of all the
+   packages in the Nix Packages collection given some arguments.
+
+   In practice, the aggregated index is used as a single stage when
+   bootstrapping. To see how the stages themselves are composed, took at
+   `pkgs/top-level` and `pkgs/stdenv`.
+
+   Default arguments are only provided for bootstrapping arguments. Normal users
+   should not import this directly but instead import `pkgs/default.nix` or
+   `default.nix`. */
 
 
 { # The system (e.g., `i686-linux') for which to build the packages.
