From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 2.12.0 -> 2.13.1
Date: Thu, 18 Oct 2018 19:33:24 +0000
Message-ID: <48550.c431134145@nixpkgs.nixlore.dev>
In-Reply-To: <48550@nixpkgs.nixlore.dev>
References: <48550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48550#issuecomment-431134145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48550&attempt_id=39bdea0c-e484-41a6-8c7f-9c8ff4ddea22)

The following builds were skipped because they don't evaluate on x86_64-darwin: systemd, apparmor-parser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
