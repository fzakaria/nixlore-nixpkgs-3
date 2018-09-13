From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parmetis: init at 4.0.3
Date: Thu, 13 Sep 2018 18:55:56 +0000
Message-ID: <46615.c421114586@nixpkgs.nixlore.dev>
In-Reply-To: <46615@nixpkgs.nixlore.dev>
References: <46615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46615#issuecomment-421114586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46615&attempt_id=2f4fee13-3822-42bb-8b12-51357a97a39e)

The following builds were skipped because they don't evaluate on aarch64-linux: parmetis

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
