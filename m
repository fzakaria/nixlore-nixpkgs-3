From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leatherman: 1.4.2 -> 1.5.0
Date: Fri, 28 Sep 2018 20:26:36 +0000
Message-ID: <47035.c425556199@nixpkgs.nixlore.dev>
In-Reply-To: <47035@nixpkgs.nixlore.dev>
References: <47035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47035#issuecomment-425556199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47035&attempt_id=64f5d269-65a1-43d5-b47b-43e60bbc5993)

The following builds were skipped because they don't evaluate on x86_64-darwin: facter, libwhereami, cpp-hocon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
