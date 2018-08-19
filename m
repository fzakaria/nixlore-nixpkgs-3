From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.17.0 -> 4.18.0
Date: Sun, 19 Aug 2018 13:16:48 +0000
Message-ID: <45218.c414127191@nixpkgs.nixlore.dev>
In-Reply-To: <45218@nixpkgs.nixlore.dev>
References: <45218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45218#issuecomment-414127191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45218&attempt_id=b5378ce2-7b91-42ab-b12f-7fde125ecf10)

The following builds were skipped because they don't evaluate on x86_64-darwin: iproute

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
