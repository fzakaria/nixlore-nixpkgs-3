From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake is unable to `find_package(Ruby)` because of unusual `with-soname` in ruby package
Date: Sun, 12 Apr 2020 17:06:48 +0000
Message-ID: <85001.c612646622@nixpkgs.nixlore.dev>
In-Reply-To: <85001@nixpkgs.nixlore.dev>
References: <85001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85001#issuecomment-612646622
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with 
```
diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 1756c13b53d..dbfea17437d 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -116,7 +116,7 @@ let
         # https://github.com/ruby/ruby/commit/97a5af62a318fcd93a4e5e4428d576c0280ddbae
         buildFlags = lib.optionals atLeast27 [ "REVISION_LATEST=0" ];

-        configureFlags = ["--enable-shared" "--enable-pthread" "--with-soname=ruby_${tag}"]
+        configureFlags = ["--enable-shared" "--enable-pthread" "--with-soname=ruby-${version}"]
           ++ op useRailsExpress "--with-baseruby=${baseruby}/bin/ruby"
           ++ op (!docSupport) "--disable-install-doc"
           ++ ops stdenv.isDarwin [
```

```
-- Running cmake version 3.16.5
-- --------FindRuby.cmake debug------------
-- _RUBY_POSSIBLE_EXECUTABLE_NAMES: ruby;ruby2.4;ruby24;ruby2.3;ruby23;ruby2.2;ruby22;ruby2.1;ruby21;ruby2.0;ruby20;ruby1.9;ruby19;ruby1.8;ruby18
-- _RUBY_POSSIBLE_LIB_NAMES: ruby;ruby-static;ruby2.6;ruby26;ruby-2.6;ruby-2.6.6
-- RUBY_ARCH_DIR: /nix/store/5nvmryah49jrzqcsx07v5dbchhzybznk-ruby-2.6.6/lib/ruby/2.6.0/x86_64-linux
-- RUBY_HDR_DIR: /nix/store/5nvmryah49jrzqcsx07v5dbchhzybznk-ruby-2.6.6/include/ruby-2.6.0
-- RUBY_POSSIBLE_LIB_DIR: /nix/store/5nvmryah49jrzqcsx07v5dbchhzybznk-ruby-2.6.6/lib
-- Found RUBY_VERSION: "2.6.6" , short: "2.6", nodot: "26"
-- _RUBY_REQUIRED_VARS: RUBY_EXECUTABLE;RUBY_INCLUDE_DIR;RUBY_LIBRARY;RUBY_CONFIG_INCLUDE_DIR
-- RUBY_EXECUTABLE: /nix/store/5nvmryah49jrzqcsx07v5dbchhzybznk-ruby-2.6.6/bin/ruby
-- RUBY_LIBRARY: /nix/store/5nvmryah49jrzqcsx07v5dbchhzybznk-ruby-2.6.6/lib/libruby-2.6.6.so
-- RUBY_INCLUDE_DIR: /nix/store/5nvmryah49jrzqcsx07v5dbchhzybznk-ruby-2.6.6/include/ruby-2.6.0
-- RUBY_CONFIG_INCLUDE_DIR: /nix/store/5nvmryah49jrzqcsx07v5dbchhzybznk-ruby-2.6.6/include/ruby-2.6.0/x86_64-linux
-- --------------------

```
