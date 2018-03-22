From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parity: new release 1.10.0
Date: Thu, 22 Mar 2018 16:39:18 +0000
Message-ID: <37618.c375373476@nixpkgs.nixlore.dev>
In-Reply-To: <37618@nixpkgs.nixlore.dev>
References: <37618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37618#issuecomment-375373476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37618&attempt_id=3fd6e2a1-1f84-4806-aa89-a34e1eb85e0d)

The following builds were skipped because they don't evaluate on x86_64-darwin: parity, parity-beta

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
