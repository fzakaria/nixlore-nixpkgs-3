From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dde-calendar: init at 1.2.5
Date: Mon, 10 Sep 2018 03:11:32 +0000
Message-ID: <46460.c419775218@nixpkgs.nixlore.dev>
In-Reply-To: <46460@nixpkgs.nixlore.dev>
References: <46460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46460#issuecomment-419775218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46460&attempt_id=5a188bc7-560f-41d9-b1bd-b3b600a87d42)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dde-calendar

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
