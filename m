From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluejeans-gui: init at 1.6.39
Date: Mon, 10 Sep 2018 20:02:49 +0000
Message-ID: <45934.c420041533@nixpkgs.nixlore.dev>
In-Reply-To: <45934@nixpkgs.nixlore.dev>
References: <45934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45934#issuecomment-420041533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45934&attempt_id=2e5b79cc-6629-43c3-9628-61b1e7d63966)

The following builds were skipped because they don't evaluate on x86_64-darwin: bluejeans-gui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
