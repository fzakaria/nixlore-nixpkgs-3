From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: add darwin support
Date: Thu, 13 Oct 2016 23:10:19 +0000
Message-ID: <19402.c253664979@nixpkgs.nixlore.dev>
In-Reply-To: <19402@nixpkgs.nixlore.dev>
References: <19402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19402#issuecomment-253664979
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Ok. Still, weird.

Definitely not certain I'm doing this right, but my attempt at dtrussing the thing failed. If I `sudo dtruss result/bin/vagrant`, it only tells me what the launcher is doing, even if I pass `-f` to follow children. If I instead `sudo dtruss -f -t open  result/embedded/bin/ruby result/embedded/gems/gems/vagrant-1.8.6/lib/vagrant/pre-rubygems.rb --help`, I get some stuff that looks relevant, but nothing about bundler loading, except for an error that gets printed before any of the dtruss output starts. [gist here](https://gist.github.com/ryanartecona/3830e20a289e2d07d8525b9e9e174fbe).
