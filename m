From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musl: apply other selected upstream fixes while rebuilding
Date: Tue, 18 Sep 2018 23:05:15 +0000
Message-ID: <46871.c422587643@nixpkgs.nixlore.dev>
In-Reply-To: <46871@nixpkgs.nixlore.dev>
References: <46871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46871#issuecomment-422587643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46871&attempt_id=307fcb2c-e07b-403f-9335-e849de5b5423)

The following builds were skipped because they don't evaluate on x86_64-darwin: musl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
