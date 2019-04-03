From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross-build
Date: Wed, 03 Apr 2019 20:15:38 +0000
Message-ID: <51842.c479642080@nixpkgs.nixlore.dev>
In-Reply-To: <51842@nixpkgs.nixlore.dev>
References: <51842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51842#issuecomment-479642080
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually jumped the gun here. I wasn't done with the complete testing and assumed that bundler + bundler deps installing would be fine.

With this merged, and a `buildEnv`:
```
buildEnv {
  name = "ruby-with-bundler";
  paths = [ bundler ruby ];
};
```
Installing using `bundle install` works fine as it did previously. Running the ruby thing doesn't.
```
Traceback (most recent call last):
        2: from bin/cap:15:in `<main>'
        1: from /nix/store/rwp5fpzqssf5m9dzbgbwsfgdzw8xajra-ruby-2.5.5/lib/ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
/nix/store/rwp5fpzqssf5m9dzbgbwsfgdzw8xajra-ruby-2.5.5/lib/ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require': cannot load such file -- bundler/setup (LoadError)
```
While with this reverted locally it works fine. Ruby 2.6 (without this reverted) works fine too. This makes me think there really is a regression here.
