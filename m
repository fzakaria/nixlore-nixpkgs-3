From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for `nix-build` to have a flag that disables the `checkPhase`.
Date: Mon, 25 Sep 2023 08:52:17 +0000
Message-ID: <55425.c1733202902@nixpkgs.nixlore.dev>
In-Reply-To: <55425@nixpkgs.nixlore.dev>
References: <55425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55425#issuecomment-1733202902
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(sorry to revive such an old issue, but it seems it's still well-indexed by search engines)

> I have an application that has a `checkPhase` running tests that involve the GPU. But on machines without the GPU they can still build the output, but cannot run the tests.

Where possible it's preferable to move those from `checkPhase` (or `installCheckPhase`) to `passthru.tests` - more details in https://nixos.org/manual/nixpkgs/unstable/#var-meta-tests
