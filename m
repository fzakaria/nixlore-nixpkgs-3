From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: 34 -> 35
Date: Thu, 12 Apr 2018 15:32:19 +0000
Message-ID: <38853.c380847384@nixpkgs.nixlore.dev>
In-Reply-To: <38853@nixpkgs.nixlore.dev>
References: <38853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38853#issuecomment-380847384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38853&attempt_id=82410d23-d8fb-4596-acb8-d9d1d1c665fe)

The following builds were skipped because they don't evaluate on x86_64-darwin: efivar

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
