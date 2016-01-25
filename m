From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix set-source-date-epoch-to-latest
Date: Mon, 25 Jan 2016 10:59:40 +0000
Message-ID: <12602.c174470696@nixpkgs.nixlore.dev>
In-Reply-To: <12602@nixpkgs.nixlore.dev>
References: <12602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12602#issuecomment-174470696
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what I am doing, what the sourceRoot variable is for and what the implication are when it's missing.

The initial problem I was trying to solve is to get rid of the noise when using a bundlerEnv:

```
installing
buildFlags:
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/ypsz7s3mrlr85r4vklj3lhqf80g9sa7m-ruby-2.2.3-p0-trollop/lib/ruby/gems/2.2.3/bin
  Gem home: /nix/store/ypsz7s3mrlr85r4vklj3lhqf80g9sa7m-ruby-2.2.3-p0-trollop/lib/ruby/gems/2.2.3
Successfully installed trollop-2.0
1 gem installed
post-installation fixup
gzipping man pages in /nix/store/ypsz7s3mrlr85r4vklj3lhqf80g9sa7m-ruby-2.2.3-p0-trollop
patching script interpreter paths in /nix/store/ypsz7s3mrlr85r4vklj3lhqf80g9sa7m-ruby-2.2.3-p0-trollop
building path(s) ‘/nix/store/b1ydn2d5c45rl00xmh9kllpys7yxymy8-ruby-2.2.3-p0-rspec-parameterized’
unpacking sources
find: cannot search `': No such file or directory
/nix/store/0p1afvl8jcpi6dvsq2n58i90w9c59vz1-set-source-date-epoch-to-latest.sh: line 12: [: : integer expression expected
patching sources
installing
buildFlags:
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/b1ydn2d5c45rl00xmh9kllpys7yxymy8-ruby-2.2.3-p0-rspec-parameterized/lib/ruby/gems/2.2.3/bin
  Gem home: /nix/store/b1ydn2d5c45rl00xmh9kllpys7yxymy8-ruby-2.2.3-p0-rspec-parameterized/lib/ruby/gems/2.2.3
```
