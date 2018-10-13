From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb: 3.2.9 -> 3.2.10
Date: Sat, 13 Oct 2018 23:29:46 +0000
Message-ID: <48343.c429583606@nixpkgs.nixlore.dev>
In-Reply-To: <48343@nixpkgs.nixlore.dev>
References: <48343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48343#issuecomment-429583606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48343&attempt_id=11bae0e2-c6f7-4972-8d23-4927ec0af24c)

The following builds were skipped because they don't evaluate on x86_64-darwin: woeusb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
