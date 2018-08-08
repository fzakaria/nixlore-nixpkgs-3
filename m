From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.92 -> 2.4.93
Date: Wed, 08 Aug 2018 21:07:41 +0000
Message-ID: <44759.c411552701@nixpkgs.nixlore.dev>
In-Reply-To: <44759@nixpkgs.nixlore.dev>
References: <44759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44759#issuecomment-411552701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44759&attempt_id=bccb855a-08ac-481f-98e5-4278e865b9df)

The following builds were skipped because they don't evaluate on x86_64-darwin: libdrm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
