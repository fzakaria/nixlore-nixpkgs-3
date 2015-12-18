From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing bundler_HEAD uninstalls ruby
Date: Fri, 18 Dec 2015 08:34:05 +0000
Message-ID: <11805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11805
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to get both ruby and bundler installed simultaneously, which is frustrating because bundler can't run with ruby.  Here's a sample session:

``` bash
[philandstuff@nixos:~]$ nix-env -e ruby
uninstalling ‘ruby-2.2.3-p0-bundler-2015-01-11’

[philandstuff@nixos:~]$ nix-env -iA nixos.ruby_2_1
installing ‘ruby-2.1.7-p0’

[philandstuff@nixos:~]$ ruby -e 'puts "hello"'
hello

[philandstuff@nixos:~]$ nix-env -iA nixos.bundler_HEAD
replacing old ‘ruby-2.1.7-p0’
installing ‘ruby-2.2.3-p0-bundler-2015-01-11’

[philandstuff@nixos:~]$ bundle
/nix/store/zzj4664wj266mnd8a1l21ggw21g4x2ya-coreutils-8.24/bin/env: ruby: No such file or directory

[philandstuff@nixos:~]$ ruby -e 'puts "hello"'
The program ‘ruby’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.ruby
  nix-env -iA nixos.ruby_1_9
  nix-env -iA nixos.ruby_2_0
  nix-env -iA nixos.ruby_2_1
  nix-env -iA nixos.ruby_2_1_0
  nix-env -iA nixos.ruby_2_1_1
  nix-env -iA nixos.ruby_2_1_2
  nix-env -iA nixos.ruby_2_1_3
  nix-env -iA nixos.ruby_2_1_6
  nix-env -iA nixos.ruby_2_2_0
  nix-env -iA nixos.ruby_2_2_2
```

This problem doesn't occur with the regular bundler package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11805
