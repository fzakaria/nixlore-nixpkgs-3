From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-kafka: add missing gnugrep gnused and cureutils deps
Date: Fri, 06 Jul 2018 12:05:52 +0000
Message-ID: <43111.c403014598@nixpkgs.nixlore.dev>
In-Reply-To: <43111@nixpkgs.nixlore.dev>
References: <43111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43111#issuecomment-403014598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43111&attempt_id=d09503fc-2d26-4101-b431-6bfce8733e26)

The following builds were skipped because they don't evaluate on aarch64-linux: apacheKafka

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
