From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.4.3 -> 2.4.4
Date: Wed, 06 Jun 2018 00:29:24 +0000
Message-ID: <41506.c394902218@nixpkgs.nixlore.dev>
In-Reply-To: <41506@nixpkgs.nixlore.dev>
References: <41506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41506#issuecomment-394902218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41506&attempt_id=2b7dadc9-0fc1-4243-b855-32ddb6b4bd20)

The following builds were skipped because they don't evaluate on x86_64-darwin: xmr-stak

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
