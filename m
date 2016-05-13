From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRubyGem: missing Gemfile features
Date: Fri, 13 May 2016 14:12:45 +0000
Message-ID: <12556.c219054540@nixpkgs.nixlore.dev>
In-Reply-To: <12556@nixpkgs.nixlore.dev>
References: <12556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12556#issuecomment-219054540
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a missing feature, maybe I should describe it better. Right now only part of the `Gemfile` format is supported.

`Gemfile`:

``` ruby
# supported
source "https://rubygems.org"

gem "foo"
gem "bar", github: "foo/bar", branch: "master"

# unsupported
gem "baz", path: "./vendor/baz"
gem "qux", git: "git@github.com/qux/qux.git"
gemspec
```
