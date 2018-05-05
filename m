From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-ecard: init at 1.2.4
Date: Sat, 05 May 2018 05:08:59 +0000
Message-ID: <39714.c386779960@nixpkgs.nixlore.dev>
In-Reply-To: <39714@nixpkgs.nixlore.dev>
References: <39714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39714#issuecomment-386779960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39714&attempt_id=11f76c10-65a1-4ed7-ab30-80f772364532)

The following builds were skipped because they don't evaluate on aarch64-linux: open-ecard

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
