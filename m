From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5integration: init at 0.3.5
Date: Mon, 03 Sep 2018 21:00:39 +0000
Message-ID: <46012.c418192314@nixpkgs.nixlore.dev>
In-Reply-To: <46012@nixpkgs.nixlore.dev>
References: <46012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46012#issuecomment-418192314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46012&attempt_id=239ab244-5201-4e7e-8a80-360ae9dee2d4)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.qt5integration

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
