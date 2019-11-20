From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: travis: console command needs 'pry'
Date: Wed, 20 Nov 2019 21:39:15 +0000
Message-ID: <73238.c556432621@nixpkgs.nixlore.dev>
In-Reply-To: <73238@nixpkgs.nixlore.dev>
References: <73238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73238#issuecomment-556432621
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using the dependencies defined by ustream, which doesn't include pry: https://github.com/travis-ci/travis.rb/blob/e8380324db0924f78d358c156536848cfa84a4f6/travis.gemspec#L350-L360

I added pry to the Gemfile dependencies over here but am currently hitting an issue:
https://github.com/zimbatm/nixpkgs/pull/new/travis-with-pry

```
$ /nix/store/fpdf65hsdzygj3kkyqirazrwwammjqfk-travis-1.8.10/bin/travis console
uninitialized constant Pry::SIMPLE_PROMPT
for a full error report, run travis report
```
