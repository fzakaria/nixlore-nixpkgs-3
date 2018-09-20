From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudev: 3.2.5 -> 3.2.6
Date: Thu, 20 Sep 2018 22:51:33 +0000
Message-ID: <47069.c423359513@nixpkgs.nixlore.dev>
In-Reply-To: <47069@nixpkgs.nixlore.dev>
References: <47069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47069#issuecomment-423359513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47069&attempt_id=8465c10c-fe55-4b44-8a66-b92b398433e8)

The following builds were skipped because they don't evaluate on x86_64-darwin: eudev

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
