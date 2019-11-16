From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Unit/ruby_modules:_error_detect_version_with_multiple_ruby_?= =?utf-8?q?=E2=80=8B=E2=80=8Bversions?=
Date: Sat, 16 Nov 2019 18:44:46 +0000
Message-ID: <73513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73513
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building a unit with multiple ruby ​​versions, the version is incorrectly detect:
```
configuring Ruby module
checking for Ruby library ... found
checking for Ruby version ... 2.4.9
 + Ruby module: ruby24.unit.so
configuring Ruby module
checking for Ruby library ... found
checking for Ruby version ... 2.4.9
 + Ruby module: ruby25.unit.so
configuring Ruby module
checking for Ruby library ... found
checking for Ruby version ... 2.4.9
 + Ruby module: ruby26.unit.so
```
`ldd ./result/modules/ruby24.unit.so | grep ruby`
```
libruby.so.2.4 => /nix/store/rmr84vhgd5x9rqmygwv2gvmwghsnj1pi-ruby-2.4.9/lib/libruby.so.2.4 (0x0000708222fb5000)
```

`ldd ./result/modules/ruby25.unit.so | grep ruby`
```
libruby.so.2.4 => /nix/store/rmr84vhgd5x9rqmygwv2gvmwghsnj1pi-ruby-2.4.9/lib/libruby.so.2.4 (0x00007544ccdb9000)
```

`ldd ./result/modules/ruby26.unit.so | grep ruby`
```
libruby.so.2.4 => /nix/store/rmr84vhgd5x9rqmygwv2gvmwghsnj1pi-ruby-2.4.9/lib/libruby.so.2.4 (0x0000756de2990000)
```

Configure module:
```
./configure ruby   --module=ruby24   --ruby=/nix/store/rmr84vhgd5x9rqmygwv2gvmwghsnj1pi-ruby-2.4.9/bin/ruby
./configure ruby   --module=ruby25   --ruby=/nix/store/8ihqn72w2v0n02dd99i7x8r9z25xkhsb-ruby-2.5.7/bin/ruby
./configure ruby   --module=ruby26   --ruby=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/bin/ruby
```
Issue in nginx/unit - https://github.com/nginx/unit/issues/349

Worked with this patch
```
diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 723a4978234..f540735285e 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -111,7 +111,7 @@ let
           cp ${config}/config.sub tool/
         '';

-        configureFlags = ["--enable-shared" "--enable-pthread"]
+        configureFlags = ["--enable-shared" "--enable-pthread" "--with-soname=ruby_${tag}" ]
           ++ op useRailsExpress "--with-baseruby=${baseruby}/bin/ruby"
           ++ op (!docSupport) "--disable-install-doc"
           ++ ops stdenv.isDarwin [
```
Is it possible to use this patch, or is there another solution?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73513
