From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-notification-daemon: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 12:51:46 +0000
Message-ID: <42230.c398387594@nixpkgs.nixlore.dev>
In-Reply-To: <42230@nixpkgs.nixlore.dev>
References: <42230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42230#issuecomment-398387594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42230&attempt_id=fb18c204-fe3f-4284-908e-1eb3387e919d)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-notification-daemon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
