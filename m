From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/graphite: fix test
Date: Thu, 10 May 2018 21:42:39 +0000
Message-ID: <40304.c388195242@nixpkgs.nixlore.dev>
In-Reply-To: <40304@nixpkgs.nixlore.dev>
References: <40304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40304#issuecomment-388195242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40304&attempt_id=c82b47dc-5d87-408b-91f4-d5d27eccca70)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.graphite

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
