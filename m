From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent: init at 4.1.1-2.11
Date: Sat, 07 Jul 2018 10:13:43 +0000
Message-ID: <43137.c403204864@nixpkgs.nixlore.dev>
In-Reply-To: <43137@nixpkgs.nixlore.dev>
References: <43137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43137#issuecomment-403204864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43137&attempt_id=9d67cf1e-01be-48b4-aa71-6ab94ee3f79e)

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
