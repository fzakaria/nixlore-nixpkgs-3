From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.2 -> 5.1.3 (18.03)
Date: Sun, 15 Jul 2018 23:20:40 +0000
Message-ID: <43592.c405125906@nixpkgs.nixlore.dev>
In-Reply-To: <43592@nixpkgs.nixlore.dev>
References: <43592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43592#issuecomment-405125906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43592&attempt_id=4fa9ea1d-be1a-4df5-a760-76cf78892803)

The following builds were skipped because they don't evaluate on x86_64-darwin: dbeaver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
