From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-settings-daemon: 1.20.1 -> 1.20.3
Date: Thu, 14 Jun 2018 09:49:24 +0000
Message-ID: <41985.c397238169@nixpkgs.nixlore.dev>
In-Reply-To: <41985@nixpkgs.nixlore.dev>
References: <41985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41985#issuecomment-397238169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41985&attempt_id=7ad434ce-a29f-48b2-84f4-d1db90342084)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-settings-daemon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
