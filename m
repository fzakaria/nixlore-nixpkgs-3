From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby gems packaging: the howto seems not to work
Date: Sat, 19 Mar 2016 12:51:36 +0000
Message-ID: <14048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to package a gem, so I followed the nixpkgs manual on that, but the resulting executable fails with:
```
/nix/store/p1smzl194057x5ixk5aymkal6cwmjq3j-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require': cannot load such file -- bundler/setup (LoadError)
        from /nix/store/p1smzl194057x5ixk5aymkal6cwmjq3j-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require'
        from ./result/bin/fpm:16:in `<main>'
```
I did this on recent master; details are in the commits: https://github.com/NixOS/nixpkgs/compare/master...vcunat:p/fpm.

I know very little about ruby stuff; perhaps someone else knows what's wrong: @cstrahan, @zimbatm.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14048
