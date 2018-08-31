From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk: 10.0.1 -> 10.0.2
Date: Fri, 31 Aug 2018 19:38:50 +0000
Message-ID: <45881.c417769451@nixpkgs.nixlore.dev>
In-Reply-To: <45881@nixpkgs.nixlore.dev>
References: <45881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45881#issuecomment-417769451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45881&attempt_id=5e68c88b-3c0c-45c4-9e3c-5371367000ff)

The following builds were skipped because they don't evaluate on aarch64-linux: openjdk10

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
