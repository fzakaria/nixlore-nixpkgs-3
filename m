From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: 52.8.0esr-7.5-1 -> 52.8.1esr-7.5-1
Date: Mon, 11 Jun 2018 20:43:01 +0000
Message-ID: <41851.c396380530@nixpkgs.nixlore.dev>
In-Reply-To: <41851@nixpkgs.nixlore.dev>
References: <41851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41851#issuecomment-396380530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41851&attempt_id=b9f5b425-6b23-4c23-baa0-0d0d6468ffa4)

The following builds were skipped because they don't evaluate on x86_64-darwin: tor-browser-unwrapped, firefoxPackages.tor-browser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
