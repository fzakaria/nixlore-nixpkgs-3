From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: 3.0.0 -> 3.0.2
Date: Mon, 22 Oct 2018 18:54:46 +0000
Message-ID: <48818.c431936362@nixpkgs.nixlore.dev>
In-Reply-To: <48818@nixpkgs.nixlore.dev>
References: <48818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48818#issuecomment-431936362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48818&attempt_id=59d53315-10ad-43a3-b6d8-35cab6e765b0)

The following builds were skipped because they don't evaluate on x86_64-darwin: lxd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
