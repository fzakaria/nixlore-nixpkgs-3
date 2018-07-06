From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanagerapplet: 1.8.10 -> 1.8.14
Date: Fri, 06 Jul 2018 20:38:23 +0000
Message-ID: <43123.c403140786@nixpkgs.nixlore.dev>
In-Reply-To: <43123@nixpkgs.nixlore.dev>
References: <43123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43123#issuecomment-403140786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43123&attempt_id=f9719a41-410c-47a4-9fca-d8e8e6831c00)

The following builds were skipped because they don't evaluate on x86_64-darwin: networkmanagerapplet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
