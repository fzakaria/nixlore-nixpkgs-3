From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5dxcb-plugin: init at 1.1.11
Date: Mon, 03 Sep 2018 18:19:09 +0000
Message-ID: <45966.c418172717@nixpkgs.nixlore.dev>
In-Reply-To: <45966@nixpkgs.nixlore.dev>
References: <45966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45966#issuecomment-418172717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45966&attempt_id=ef4d97ec-e9e6-4947-aaea-51bed7993c3a)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.qt5dxcb-plugin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
