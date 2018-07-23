From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runelite: init at 1.6.0
Date: Mon, 23 Jul 2018 15:09:41 +0000
Message-ID: <43596.c407092085@nixpkgs.nixlore.dev>
In-Reply-To: <43596@nixpkgs.nixlore.dev>
References: <43596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43596#issuecomment-407092085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43596&attempt_id=30627c2c-7d1f-4d79-a603-0ccb23bb8b1f)

The following builds were skipped because they don't evaluate on aarch64-linux: runelite

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
