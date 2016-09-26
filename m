From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Mon, 26 Sep 2016 22:48:19 +0000
Message-ID: <18792.c249720109@nixpkgs.nixlore.dev>
In-Reply-To: <18792@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#issuecomment-249720109
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it all working! The rubygems patches: https://github.com/rubygems/rubygems/compare/v2.6.6...zimbatm:v2.6.6-nix
- [x] `gem install` with GEM_HOME
- [x] `gem install` without GEM_HOME defaults to user
- [x] `bundle install` with GEM_HOME
- [x] `bundle install` without GEM_HOME defaults to user

So now it works like a RVM install for the user.

On the derivation side, buildRubyGem uses `--no-env-shebang` and so isn't affected by the change. The only potential issue is if a package calls `gem install` directly.
