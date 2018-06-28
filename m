From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: 0.8.5 -> 0.9.0
Date: Thu, 28 Jun 2018 01:42:49 +0000
Message-ID: <42694.c400883976@nixpkgs.nixlore.dev>
In-Reply-To: <42694@nixpkgs.nixlore.dev>
References: <42694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42694#issuecomment-400883976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42694&attempt_id=6f72b7c2-8e0c-4180-b157-dfb70a052a6a)

The following builds were skipped because they don't evaluate on x86_64-darwin: nftables

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
