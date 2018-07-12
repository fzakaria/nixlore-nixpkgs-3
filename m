From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.23.0 -> 0.24.0
Date: Thu, 12 Jul 2018 07:06:02 +0000
Message-ID: <43392.c404411287@nixpkgs.nixlore.dev>
In-Reply-To: <43392@nixpkgs.nixlore.dev>
References: <43392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43392#issuecomment-404411287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43392&attempt_id=f86ac191-6199-4e77-b3f8-dabe10885216)

The following builds were skipped because they don't evaluate on aarch64-linux: ponyc, pony-stable

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
