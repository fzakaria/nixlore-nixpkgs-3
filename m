From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mesos: fix non-deterministic service and test failure
Date: Fri, 11 May 2018 18:14:24 +0000
Message-ID: <40373.c388443677@nixpkgs.nixlore.dev>
In-Reply-To: <40373@nixpkgs.nixlore.dev>
References: <40373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40373#issuecomment-388443677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40373&attempt_id=8ee5e5af-7bd0-46cb-8764-8124038ba553)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.mesos

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
