From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error using ghc821 in nix shell
Date: Thu, 27 Jul 2017 18:02:42 +0000
Message-ID: <27652.c318440089@nixpkgs.nixlore.dev>
In-Reply-To: <27652@nixpkgs.nixlore.dev>
References: <27652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27652#issuecomment-318440089
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Oh sorry I mean `$PWD`, to get the full path of the current directory.

>  maybe it has to do with what version of nixpkgs I'm actually referencing by mistake.

Yes, it has everything to do with that.

`-I` appends an entry to `NIX_PATH`, which is, most orthodoxly, a `:`-separated list of `key=value` pairs, where the keys are used in `<foo>` `<bar>` `<baz>`. If there is no value, I guess as you found it defaults to the current working directory. If there is no key there is some back compat logic but it's flaky, as you found.
