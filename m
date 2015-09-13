From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: buildRubyGem: Don't use fetchgit with leaveDotGit
Date: Sun, 13 Sep 2015 10:56:17 +0000
Message-ID: <9830.c139859940@nixpkgs.nixlore.dev>
In-Reply-To: <9830@nixpkgs.nixlore.dev>
References: <9830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9830#issuecomment-139859940
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be a good stop-gap solution until we get a deterministic git. I remember using `git log --oneline | wc -l` for the tiny version in some of my gems for example. I think you'll see other people do other things with the git executable.

But most of the cases are going to be the gems created with `bundle gem <NAME>` where `git ls-files -z` is used. Some older versions of bundler also use `git ls-files` without the `-z` option:
``` ruby
s.files         = `git ls-files`.split("\n")
s.test_files    = `git ls-files -- {test,spec,features}/*`.split("\n")
s.executables   = `git ls-files -- bin/*`.split("\n").map{ |f| File.basename(f) }
```
