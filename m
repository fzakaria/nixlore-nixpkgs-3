From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 5.38 -> 5.39
Date: Tue, 17 Apr 2018 01:45:32 +0000
Message-ID: <39032.c381803184@nixpkgs.nixlore.dev>
In-Reply-To: <39032@nixpkgs.nixlore.dev>
References: <39032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39032#issuecomment-381803184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39032&attempt_id=6353ce3a-1b1f-481e-a436-f8148f14c65f)

The following builds were skipped because they don't evaluate on x86_64-darwin: xscreensaver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
