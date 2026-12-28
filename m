From: "Jeremy Albinet" <3602453+jeremy-albinet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon: fix build with rust 1.100
Date: Mon, 28 Dec 2026 16:53:57 +0000
Message-ID: <608577.patch.92fc641bc6a6@nixpkgs.nixlore.dev>
In-Reply-To: <608577@nixpkgs.nixlore.dev>
References: <608577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608577/commits/92fc641bc6a6307697839f624471db8b0cc3e695
X-GitHub-Login: jeremy-albinet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-url-parse 0.6.0 does not compile with rustc 1.100, which rejects the
`<dyn Parser<..> as Parser<..>>::Output` types in src/types/spec.rs with
E0038 (the trait `Parser` is not dyn compatible). moon pins rustc 1.99.0 in
rust-toolchain.toml, so upstream CI does not hit this.

Patch the vendored crate with the upstream fix from
https://github.com/tjtelan/git-url-parse-rs/pull/84, which is still open.
moon 3.x drops git-url-parse in favour of gix and will not need this.

Assisted-by: Claude Code, claude-opus-5
---
 .../mo/moon/git-url-parse-dyn-parser.patch    | 74 +++++++++++++++++++
 pkgs/by-name/mo/moon/package.nix              |  5 ++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/mo/moon/git-url-parse-dyn-parser.patch

diff --git a/pkgs/by-name/mo/moon/git-url-parse-dyn-parser.patch b/pkgs/by-name/mo/moon/git-url-parse-dyn-parser.patch
new file mode 100644
index 000000000000..67908e6e3ae1
--- /dev/null
+++ b/pkgs/by-name/mo/moon/git-url-parse-dyn-parser.patch
@@ -0,0 +1,74 @@
+diff --git a/src/types/spec.rs b/src/types/spec.rs
+index 5ec76cb..aa5bdd2 100644
+--- a/src/types/spec.rs
++++ b/src/types/spec.rs
+@@ -370,14 +370,8 @@ impl UrlSpecParser {
+     }
+ 
+     /// RFC 3986 path-abempty
+-    fn path_abempty_parser<'url>(
+-    ) -> impl Parser<
+-        &'url str,
+-        Output = <dyn Parser<&'url str, Output = &'url str, Error = nom::error::Error<&'url str>> as Parser<
+-            &'url str,
+-        >>::Output,
+-        Error = nom::error::Error<&'url str>,
+-    >{
++    fn path_abempty_parser<'url>()
++    -> impl Parser<&'url str, Output = &'url str, Error = nom::error::Error<&'url str>> {
+         #[cfg(feature = "log")]
+         {
+             debug!("parsing abempty path");
+@@ -394,14 +388,8 @@ impl UrlSpecParser {
+     }
+ 
+     /// Not part of RFC 3986 - ssh-based url path
+-    fn path_ssh_parser<'url>(
+-    ) -> impl Parser<
+-        &'url str,
+-        Output = <dyn Parser<&'url str, Output = &'url str, Error = nom::error::Error<&'url str>> as Parser<
+-            &'url str,
+-        >>::Output,
+-        Error = nom::error::Error<&'url str>,
+-    >{
++    fn path_ssh_parser<'url>()
++    -> impl Parser<&'url str, Output = &'url str, Error = nom::error::Error<&'url str>> {
+         #[cfg(feature = "log")]
+         {
+             debug!("Parsing ssh path");
+@@ -418,14 +406,8 @@ impl UrlSpecParser {
+     }
+ 
+     /// RFC 3986 path-rootless
+-    fn path_rootless_parser<'url>(
+-    ) -> impl Parser<
+-        &'url str,
+-        Output = <dyn Parser<&'url str, Output = &'url str, Error = nom::error::Error<&'url str>> as Parser<
+-            &'url str,
+-        >>::Output,
+-        Error = nom::error::Error<&'url str>,
+-    >{
++    fn path_rootless_parser<'url>()
++    -> impl Parser<&'url str, Output = &'url str, Error = nom::error::Error<&'url str>> {
+         #[cfg(feature = "log")]
+         {
+             debug!("Parsing rootless path");
+@@ -441,15 +423,9 @@ impl UrlSpecParser {
+     }
+ 
+     /// consuming parser for `git:` (short git) as scheme for normalizing
+-    fn short_git_scheme_parser<'url>() -> impl Parser<
+-        &'url str,
+-        Output = <dyn Parser<
+-            &'url str,
+-            Output = Option<&'url str>,
+-            Error = nom::error::Error<&'url str>,
+-        > as Parser<&'url str>>::Output,
+-        Error = nom::error::Error<&'url str>,
+-    > {
++    fn short_git_scheme_parser<'url>()
++    -> impl Parser<&'url str, Output = Option<&'url str>, Error = nom::error::Error<&'url str>>
++    {
+         #[cfg(feature = "log")]
+         {
+             debug!("Parsing short git scheme");
diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index b29a2633c0df..ffb784319a80 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -28,6 +28,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-+HrtqqHrOwH5qEreqH+xHDBgNX5xyUXZGIAIKpdWtu0=";
 
+  # Fix build with rust >= 1.100, backport of https://github.com/tjtelan/git-url-parse-rs/pull/84
+  postPatch = ''
+    patch -p1 -d $cargoDepsCopy/*/git-url-parse-0.6.0 < ${./git-url-parse-dyn-parser.patch}
+  '';
+
   env = {
     RUSTFLAGS = "-C strip=symbols";
     OPENSSL_NO_VENDOR = 1;
