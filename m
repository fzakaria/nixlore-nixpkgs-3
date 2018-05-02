From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webtorrent_desktop: 0.19.0 -> 0.20.0
Date: Wed, 02 May 2018 16:03:12 +0000
Message-ID: <39861.c386030351@nixpkgs.nixlore.dev>
In-Reply-To: <39861@nixpkgs.nixlore.dev>
References: <39861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39861#issuecomment-386030351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39861&attempt_id=00b9e84b-6d55-4db8-92c0-ad49d63372b9)

The following builds were skipped because they don't evaluate on x86_64-darwin: webtorrent_desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
