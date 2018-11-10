From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 3.0.8 -> 3.0.9
Date: Sat, 10 Nov 2018 01:03:42 +0000
Message-ID: <50097.c437542364@nixpkgs.nixlore.dev>
In-Reply-To: <50097@nixpkgs.nixlore.dev>
References: <50097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50097#issuecomment-437542364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50097&attempt_id=5cd6b3b5-c823-4f1c-8080-23d2cde48e4c)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnu-efi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
