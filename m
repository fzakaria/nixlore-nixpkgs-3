From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] word2vec: fix build
Date: Sun, 17 Nov 2019 16:17:13 +0000
Message-ID: <73552.r318029393@nixpkgs.nixlore.dev>
In-Reply-To: <73552@nixpkgs.nixlore.dev>
References: <73552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73552#pullrequestreview-318029393
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

below the version attribute, do you mind adding `disabled = isPy27;`

```
  ERROR: Package 'word2vec' requires a different Python: 2.7.17 not in '>=3.0,!=3.0.*,!=3.1.*,!=3.2.*,!=3.3.*'
cannot build derivation '/nix/store/d37w0kpisal8rafmnmkvfvvspzd72qfx-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 17 copied (376.6 MiB), 72.5 MiB DL]
error: build of '/nix/store/d37w0kpisal8rafmnmkvfvvspzd72qfx-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73552
1 package failed to build:
python27Packages.word2vec
```
