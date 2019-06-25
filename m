From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: add rouge to dependencies
Date: Tue, 25 Jun 2019 19:59:24 +0000
Message-ID: <63689.c505599569@nixpkgs.nixlore.dev>
In-Reply-To: <63689@nixpkgs.nixlore.dev>
References: <63689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63689#issuecomment-505599569
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, reproduced, (@danbst)

your command works ok only if Gemfile.lock is present, however, it doesn't add new libs to it, only converts the lock file to gemset.nix.

to add rouge to the lock file, one apparently needs to run `bundix -m`, which runs ruby things.. that fail to install mathematical because there are no binary dependencies installed:
```
<compiling things and dep errors>
An error occurred while installing mathematical (1.6.12), and Bundler cannot continue.
Make sure that `gem install mathematical -v '1.6.12' --source 'https://rubygems.org/'` succeeds before bundling.                                                             
```
Thus, I still don't see any other alternative rather than in this PR.

I'll update the readme to adoc though :)
