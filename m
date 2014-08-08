From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Pleasant Ruby support
Date: Fri, 08 Aug 2014 05:45:57 +0000
Message-ID: <3491.c51565545@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491#issuecomment-51565545
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hooray for Ruby packaging progress!
On Aug 7, 2014 10:25 PM, "Joel Taylor" notifications@github.com wrote:

> WIP, DO NOT MERGE.
> 
> Makes Ruby support more like Python. rubyLibs.buildRubyGem is now a
> proper function. rubyLibs is now ruby19Libs, and there are also ruby18Libs
> and ruby2Libs.
> 
> I've written a Ruby script that wraps bundler and can generate a
> complying nix expression from a Gemfile, but it's not yet ready for the
> general public to use. It will be called nix-bundle unless someone thinks
> of a better name.
> 
> I've removed all the generated gems from gems.nix except for some
> essentials, and I've converted those to "proper" packages.
> 
> There are a few reasons why I think this is necessary:
> 
>    -
> 
>    Managing other package repositories within nix is already a huge pain,
>    since it basically duplicates the work of all maintainers on those
>    repositories.
> 
>    This hasn't been much of an issue in nixpkgs (AFAICT) because the best
>    third-party package repo support we have is for Hackage, which has
>    something like 7500 packages. Rubygems, NPM, and Maven all have over
>    80,000. I don't think it's realistic to try to maintain parity with any of
>    those three, let alone all three of them. haskell-packages.nix is 3000
>    lines and pkgs/development/libraries/haskell is 27000. Math tells me
>    that a half-decent mirror of Rubygems would be about 320,000 lines of Nix.
>    (Poor nix-env -i!)
>     -
> 
>    gem nix is a step in the right direction, as is the separation of gems
>    and patches. I do however find it unsatisfactory that you get a choice of
>    the nixpkgs gems, or your own global ones in ~/.nixpkgs; nothing
>    per-project. Also, the nix gem was awfully annoying to install.
>    -
> 
>    Any tool, whether it be gem nix or nix-bundle or whatever else, will
>    eventually have a serious breakdown and fail to generate a usable
>    expression. In these cases, I'd like what's generate to look as close as
>    possible to an ordinary derivation. That way novice users won't have to
>    tear their hair out trying to fix something that looks absolutely nothing
>    like a nix package.
> 
> There's some documentation in gems.nix about how I intend this to be
> used, but here's a simple overview:
> 1. Provide a few "essential" gems in nixpkgs.
> 2. Provide a function, importGems, that takes a nixfile and merges the
>    gems in it with the nixpkgs ones.
> 3. Also in nixpkgs, include some gems for which patching is necessary,
>    offloading the work that humans/bundle-to-nix would have to do. One example
>    I can think of is libv8, which is a configuration nightmare.
> 
> So in default.nix for one of my projects, I use
> 
> buildInputs = [ ... ] ++ (with rubyLibs.importGems ./nix/gems.nix {}; [ capistrano sshkit ]);
> 
> TODO:
> -  Add nix-bundle to this PR
> -  Port and verify all the patches in patches.nix
> 
> I'd welcome input here; this is by no means a perfect solution. I hope we
> 
> ## can get there though. :)
> 
> You can merge this Pull Request by running
> 
>   git pull https://github.com/joelteon/nixpkgs pleasant-ruby
> 
> Or view, comment on, or merge it at:
> 
>   https://github.com/NixOS/nixpkgs/pull/3491
> Commit Summary
> - pleasant ruby
> - some improvements
> - add libs to GEM_PATH
> - stop using gross dependency resolution
> - allow importGems to override cp args
> 
> File Changes
> - _M_ pkgs/development/interpreters/ruby/gem.nix
>   https://github.com/NixOS/nixpkgs/pull/3491/files#diff-0 (131)
> - _A_ pkgs/development/interpreters/ruby/gems.nix
>   https://github.com/NixOS/nixpkgs/pull/3491/files#diff-1 (88)
> - _M_ pkgs/development/interpreters/ruby/rubygems.nix
>   https://github.com/NixOS/nixpkgs/pull/3491/files#diff-2 (4)
> - _M_ pkgs/top-level/all-packages.nix
>   https://github.com/NixOS/nixpkgs/pull/3491/files#diff-3 (9)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/3491.patch
> - https://github.com/NixOS/nixpkgs/pull/3491.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3491.
