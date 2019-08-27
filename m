From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Tue, 27 Aug 2019 03:20:32 +0000
Message-ID: <67510.c525119675@nixpkgs.nixlore.dev>
In-Reply-To: <67510@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#issuecomment-525119675
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whereas shards I'd think would need a shard.yaml file

When you do ```crystal init app foo```, it will create a ```shard.yml``` file with (amongst other things), this:
```yaml
targets:
  foo:
    main: src/foo.cr
```
Which is enough for you to build with ```shards build```.

Except for ```crystal2nix.cr```, I don't think anybody invokes the crystal compiler directly.
