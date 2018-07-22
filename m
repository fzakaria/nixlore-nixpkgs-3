From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.5 -> 1.6
Date: Sun, 22 Jul 2018 04:06:05 +0000
Message-ID: <43953.c406839559@nixpkgs.nixlore.dev>
In-Reply-To: <43953@nixpkgs.nixlore.dev>
References: <43953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43953#issuecomment-406839559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43953&attempt_id=c083f437-8de0-4a91-8478-547bdc5d6bbd)

The following builds were skipped because they don't evaluate on x86_64-darwin: autorandr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
