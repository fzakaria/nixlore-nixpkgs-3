From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Mon, 17 Sep 2018 18:28:31 +0000
Message-ID: <46362.c422121370@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-422121370
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a commit that fixes this.

Trying an Alacritty build on Darwin with a slightly changed dependency hash leads to:

```
To use vendored sources, add this to your .cargo/config for this project:
output path ‘/nix/store/0wqzscwlczmb8s61jc66wwqjpv9milfr-alacritty-unstable-2018-08-05-vendor’ has r:sha256 hash
‘0ms0248bb2lgbzcqks6i0qhn1gaiim3jf1kl17qw52c8an3rc652’ when 
‘1ms0248bb2lgbzcqks6i0qhn1gaiim3jf1kl17qw52c8an3rc652’ was expected
cannot build derivation ‘/nix/store/jkk6kj7vbn2ir9z6rj29liivdzx3zdxy-alacritty-unstable-2018-08-05.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jkk6kj7vbn2ir9z6rj29liivdzx3zdxy-alacritty-unstable-2018-08-05.drv’ failed
```

So the hashes are indeed the same :)

I cherry-picked these commits to master so I wouldn't have to build all of stdenv ([branch](https://github.com/Infinisil/nixpkgs/commits/cargo))
