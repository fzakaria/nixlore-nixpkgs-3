From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statsd: mark broken, disable nixos test
Date: Wed, 05 Sep 2018 14:00:55 +0000
Message-ID: <46097.c418741879@nixpkgs.nixlore.dev>
In-Reply-To: <46097@nixpkgs.nixlore.dev>
References: <46097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46097#issuecomment-418741879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46097&attempt_id=3689b9fc-531c-4288-9c18-54e98d35fd09)

The following builds were skipped because they don't evaluate on x86_64-darwin: statsd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
