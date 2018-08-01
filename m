From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent: init at 4.1.1-2.11
Date: Wed, 01 Aug 2018 19:20:56 +0000
Message-ID: <43137.c409691599@nixpkgs.nixlore.dev>
In-Reply-To: <43137@nixpkgs.nixlore.dev>
References: <43137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43137#issuecomment-409691599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43137&attempt_id=c795dab9-0c97-457d-885c-ebbdb90aec94)

The following builds were skipped because they don't evaluate on aarch64-linux: confluent

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
