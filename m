From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchzip and friends: Set "name" to "source" by default"
Date: Tue, 31 Oct 2017 08:16:28 +0000
Message-ID: <31004.c340690621@nixpkgs.nixlore.dev>
In-Reply-To: <31004@nixpkgs.nixlore.dev>
References: <31004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31004#issuecomment-340690621
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is incorrect. The output hash does *not* depend on `name`. The store path does, but changing the store path should not be a problem.

For example, building `nix-repl.src` with `name` set to `foo` or `bar` respectively gives store paths:
```
/nix/store/gbxjginw6h789qp5xk9m788zqrgc43ms-foo
/nix/store/hbz2r8m1czcsfjg6yvn27263zgks3gwm-bar
```
without requiring a change to the `outputHash`.
