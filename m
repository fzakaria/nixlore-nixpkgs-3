From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtkwidget: init at 2.0.9.3
Date: Sun, 02 Sep 2018 18:22:56 +0000
Message-ID: <45955.c417949424@nixpkgs.nixlore.dev>
In-Reply-To: <45955@nixpkgs.nixlore.dev>
References: <45955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45955#issuecomment-417949424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45955&attempt_id=57952493-ccec-4062-9308-59a08009566c)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dtkcore, deepin.dtkwidget

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
