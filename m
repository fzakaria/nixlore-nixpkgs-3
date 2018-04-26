From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 2.4.2 -> 2.4.3
Date: Thu, 26 Apr 2018 14:05:45 +0000
Message-ID: <39553.c384653310@nixpkgs.nixlore.dev>
In-Reply-To: <39553@nixpkgs.nixlore.dev>
References: <39553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39553#issuecomment-384653310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39553&attempt_id=ee69b469-7eee-4be8-906e-1a18bb2be0e3)

The following builds were skipped because they don't evaluate on x86_64-darwin: darktable

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
