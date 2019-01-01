From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Tue, 01 Jan 2019 04:00:19 +0000
Message-ID: <49206.c450708430@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-450708430
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to update Termonad to a more recent version of nixpkgs (master from around 2018-12-23), but it doesn't look like it has fixed this problem.

Here's a commit that can be used to reproduce this problem:

```sh
$ git clone git@github.com:cdepillabout/termonad.git
$ git checkout 5a4e05d1c4
$ stack build
...
```

This should fail when building `haskell-gi` with the same errors as above.

I had an idea of trying to work around this with something like `buildFHSUserEnv`.  I'll have to see if I can get something like that working.
