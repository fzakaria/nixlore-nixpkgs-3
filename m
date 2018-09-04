From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-menu: init at 3.3.10
Date: Tue, 04 Sep 2018 06:42:49 +0000
Message-ID: <46022.c418258011@nixpkgs.nixlore.dev>
In-Reply-To: <46022@nixpkgs.nixlore.dev>
References: <46022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46022#issuecomment-418258011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46022&attempt_id=aef89106-4e6c-45ce-97d7-f60d5bc50b6a)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-terminal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
