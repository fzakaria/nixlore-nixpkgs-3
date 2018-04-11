From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldpd: 0.9.9 -> 1.0.1
Date: Wed, 11 Apr 2018 04:26:10 +0000
Message-ID: <38718.c380323188@nixpkgs.nixlore.dev>
In-Reply-To: <38718@nixpkgs.nixlore.dev>
References: <38718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38718#issuecomment-380323188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38718&attempt_id=350f8d8a-71b9-4252-ae2f-cbdffed0c9d9)

The following builds were skipped because they don't evaluate on x86_64-darwin: lldpd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
