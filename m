From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Wed, 07 Aug 2019 18:05:09 +0000
Message-ID: <65724.c519207913@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-519207913
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that patch applied and without it, I don't see any `cargo test` in the log:

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
no Makefile or custom buildPhase, doing nothing
```

Currently, `buildPhase` is not null because I've set it to `make $makeFlags build-release` I guess this is the reason I don't see any tests going on. Do you agree @worldofpeace that `buildPhase` should be overridden like this? I guess if it does, we should override `checkPhase` as well.
