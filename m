From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Watir
Date: Tue, 13 Dec 2016 14:18:47 +0000
Message-ID: <21073.c266749641@nixpkgs.nixlore.dev>
In-Reply-To: <21073@nixpkgs.nixlore.dev>
References: <21073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21073#issuecomment-266749641
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that Watir is also published as a ruby gem and is supposed to be used as a DSL. Are you familiar with the ruby ecosystem?

You could package it yourself locally with the following few steps.
1. Create a `Gemfile` containing
```
source "https://rubygems.org"
gem "watir"
```
2. Resolve all ruby dependencies with bundler. This generates a `Gemfile.lock` file
```
`nix-build '<nixpkgs>' -A bundler`/bin/bundler lock
```
3. Run bundix to create a `gemset.nix` file from `Gemfile.lock`
```
`nix-build '<nixpkgs>' -A bundix`/bin/bundix
```
4. Use it in a nix expression (skeleton provided below)
```
with import <nixpkgs> {};
{
  env = bundlerEnv {
    name = "watir-env";
    gemfile = ./Gemfile;
    lockfile = ./Gemfile.lock;
    gemset = ./gemset.nix;
  };
}
```
For a walkthrough see e.g. http://blog.arkency.com/2016/04/packaging-ruby-programs-in-nixos/
