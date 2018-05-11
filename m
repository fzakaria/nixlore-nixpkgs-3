From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: remove assertion (allow 5GHz channels)
Date: Fri, 11 May 2018 11:10:37 +0000
Message-ID: <40334.c388334307@nixpkgs.nixlore.dev>
In-Reply-To: <40334@nixpkgs.nixlore.dev>
References: <40334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40334#issuecomment-388334307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40334&attempt_id=2c2bd08c-b3b2-4932-9bc9-f1d4ff07a254)

The following builds were skipped because they don't evaluate on x86_64-darwin: hostapd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
