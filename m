From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolf-shaper: init at 0.1.6
Date: Wed, 31 Oct 2018 17:24:27 +0000
Message-ID: <49087.c434775657@nixpkgs.nixlore.dev>
In-Reply-To: <49087@nixpkgs.nixlore.dev>
References: <49087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49087#issuecomment-434775657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49087&attempt_id=e9a10b67-13ef-40a3-8d39-9e845d8ad65c)

The following builds were skipped because they don't evaluate on x86_64-darwin: wolf-shaper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
