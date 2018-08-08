From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: name collision in input Nix expressions, skipping ~/.nix-defexpr/channels_root/nixpkgs'
Date: Wed, 08 Aug 2018 18:41:42 +0000
Message-ID: <44721.c411510165@nixpkgs.nixlore.dev>
In-Reply-To: <44721@nixpkgs.nixlore.dev>
References: <44721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44721#issuecomment-411510165
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for your quick response !

yeah I made my way somehow over to this job queue https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-jobs and saw that **at least clang 6 should be available**.

> nixbldXXX

yes thats what they are but before creating a dozen users it would be nice to ask for permission.

Also, it first seemed as if all the installer would do is create /nix but in the end it created all those users, created a whole bunch of dotfiles and dotdirectories, which in order to understand what they do probably require to understand the whole nix stack and furthermore the installer just said "hey run this nix-env bla command" which then in turn downloaded a gigabyte of packages without any notice/ warning/ question.

not a very nice experience to start from but maybe this can somehow be made into a working installation. I'm at least to somewhat hostile grammar from homebrew (bottle keg etc) but did not expect the same learning curve here.

Is there an easy explanation what all those nix folders/ files in my home dir do? I get there is .nix_profile for the symlinks for my current set of installed packages and probably some config file to specify my current package setup but other than that....

another technical question that was not answered in the docs was how nix-shell works in regards to package installation. In the example it was shown how you can do nix-shell foo to install foo, but what if I'm already In such a shell and want to install an additional package bar? nix-env was not available but I'm sure there is/ should be a way to install another package into such a tmp shell?
