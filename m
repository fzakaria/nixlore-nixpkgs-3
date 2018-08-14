From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add licenses: alsa[Utils,Tools,Oss], altermime
Date: Tue, 14 Aug 2018 13:01:22 +0000
Message-ID: <45023.c412863420@nixpkgs.nixlore.dev>
In-Reply-To: <45023@nixpkgs.nixlore.dev>
References: <45023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45023#issuecomment-412863420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45023&attempt_id=08ee5372-08b5-44ab-ac6d-b4388abf5cb8)

The following builds were skipped because they don't evaluate on x86_64-darwin: alsaOss

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
