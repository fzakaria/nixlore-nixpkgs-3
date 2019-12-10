From: "waiting-for-dev" <waiting-for-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rails: init at 6.0.1
Date: Tue, 10 Dec 2019 17:27:49 +0000
Message-ID: <74925.c564142662@nixpkgs.nixlore.dev>
In-Reply-To: <74925@nixpkgs.nixlore.dev>
References: <74925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74925#issuecomment-564142662
X-GitHub-Login: waiting-for-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to update rails through `./maintainers/scripts/update-ruby-packages` script, while at the same time I'm learning how this process works. Unless I'm missing something I think it works in a very unsustainable way.

According to my understanding, all gems that will be available through `ruby.withPackages` are taken from [`pkgs/development/ruby-modules/with-packages/Gemfile`](https://github.com/NixOS/nixpkgs/blob/e16df73d3040526fdf5f6a34adae79dedb0387ba/pkgs/development/ruby-modules/with-packages/Gemfile). This basically means that each available gem must be compatible with any other gem listed there, even if you're not going to install it ever.

In this case, trying to update rails doesn't go beyond 4.2 version, only because another listed gem called [cocoapods](https://rubygems.org/gems/cocoapods) depends on activesupport >= 4 < 5, while rails 6 (last version) requires activesupport 6.

I think it's extremely problematic to depend on all gem maintainers keeping its dependencies updated in order to provide updated ruby packages for nix. WDYT?
