From: "arthuraa" <arthuraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compass can't find adaptor for it's own mixins
Date: Thu, 28 Oct 2021 19:44:58 +0000
Message-ID: <15676.c954147606@nixpkgs.nixlore.dev>
In-Reply-To: <15676@nixpkgs.nixlore.dev>
References: <15676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15676#issuecomment-954147606
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a similar issue and found a temporary fix.

When I tried to run the `nixpkgs` version of `compass`, I got the following error:
```
Traceback (most recent call last):
	3: from /nix/store/23lhhnd74wjsxmr95ff6qdzdwfq4gli6-compass-1.0.3/bin/compass:19:in `<main>'
	2: from /nix/store/bdx3by3bv426w0mrfcjhm7n04sgz323n-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler.rb:149:in `setup'
	1: from /nix/store/bdx3by3bv426w0mrfcjhm7n04sgz323n-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/runtime.rb:13:in `setup'
/nix/store/bdx3by3bv426w0mrfcjhm7n04sgz323n-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/definition.rb:426:in `ensure_equivalent_gemfile_and_lockfile': You are trying to install in deployment mode after changing (Bundler::ProductionError)
your Gemfile. Run `bundle install` elsewhere and add the
updated ../../../../nix/store/qr4w9cn9qbhf0p3djal8gzdncip0ac9y-gemfile-and-lockfile/Gemfile.lock to version control.

If this is a development machine, remove the /nix/store/qr4w9cn9qbhf0p3djal8gzdncip0ac9y-gemfile-and-lockfile/Gemfile freeze 
by running ``.

The list of sources changed

You have added to the Gemfile:
* source: locally installed gems
```
Rather than trying to use this recipe, I then tried to setup a new fresh  `bundlerEnv` with compass included. I first copied the compass `Gemfile` in a new directory:
```
source "https://rubygems.org" do
  gem 'compass'
end
```
Then, I regenerated the `Gemfile.lock` and `gemset.nix` files (this seems to be important: copying them from the nixpkgs repository caused things to break):
```
nix-shell -p bundler -p bundix --command "bundle; bundix"
```
Then, I created a fresh environment in a `shell.nix` file:
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

let gems = bundlerEnv {
      name = "test-compass";
      gemdir = ./.;
    };
in

mkShell {
  buildInputs = [ gems ];
}
```
(I also tried to regenerate the auxiliary gem files in the `nixpkgs` repository and build the recipe using the original compass `default.nix` file. I might have done something wrong, but this didn't fix the issue.)

Now, if I launch `nix-shell`, I was able to compile the example project in https://github.com/NixOS/nixpkgs/issues/15676#issue-156582269.
