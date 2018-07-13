From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: 7.2 -> 8.1 (libxc 3.0.1 -> 4.2.3)
Date: Fri, 13 Jul 2018 22:19:33 +0000
Message-ID: <43484.c404968028@nixpkgs.nixlore.dev>
In-Reply-To: <43484@nixpkgs.nixlore.dev>
References: <43484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43484#issuecomment-404968028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43484&attempt_id=d3b5478c-d8c3-41ee-9083-9a21c33ff4f6)

The following builds were skipped because they don't evaluate on aarch64-linux: libxc, octopus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
