From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundlerEnv does not match bundler gem to ruby version
Date: Sat, 19 Jan 2019 06:14:32 +0000
Message-ID: <54303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54303
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building a ruby app based on bundlerEnv, the generated bin stub includes a reference to global bundler, which only includes bundler for the default ruby version.
```
$ grep bundler $(nix-build . -A rubocop)/bin/rubocop
Gem.use_paths("/nix/store/gz9z1zhwwvlz8fflx0rxvl8gqi8s6p7f-bundler-1.17.2/lib/ruby/gems/2.3.0", ENV["GEM_PATH"])
```
```
$ ls /nix/store/gz9z1zhwwvlz8fflx0rxvl8gqi8s6p7f-bundler-1.17.2/lib/ruby/gems/
2.5.0
```
### Steps to reproduce

Modify the nix package for rubocop to call bundlerEnv with non-standard ruby, like `bundlerEnv { ruby = ruby_2_3; }`, and attempt to run the result. The following error is expected:
```
/nix/store/kyxxk7azqapja83v38mkgsnr5d6wg889-ruby-2.3.8/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require': cannot load such file -- bundler (LoadError)
	from /nix/store/kyxxk7azqapja83v38mkgsnr5d6wg889-ruby-2.3.8/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require'
	from ./result/bin/rubocop:15:in `<main>'
```
To make this work, something like this works:
```patch
diff --git a/pkgs/development/tools/rubocop/default.nix b/pkgs/development/tools/rubocop/default.nix
index 2b9792e4df2..3735d725bc2 100644
--- a/pkgs/development/tools/rubocop/default.nix
+++ b/pkgs/development/tools/rubocop/default.nix
@@ -1,9 +1,17 @@
-{ lib, bundlerEnv, ruby }:
+{ lib, bundlerEnv, bundler, ruby_2_3 }:

-bundlerEnv rec {
+let
+  bundlerEnv_ = bundlerEnv.override {
+    bundler = bundler.override {
+      ruby = ruby_2_3;
+    };
+  };
+in
+
+bundlerEnv_ rec {
   pname = "rubocop";

-  inherit ruby;
+  ruby = ruby_2_3;

   gemdir = ./.;
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.93, NixOS, 18.09.1922.97e0d53d669 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54303
