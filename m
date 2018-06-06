From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvwm: 2.6.7 -> 2.6.8
Date: Wed, 06 Jun 2018 11:46:07 +0000
Message-ID: <41565.c395040346@nixpkgs.nixlore.dev>
In-Reply-To: <41565@nixpkgs.nixlore.dev>
References: <41565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41565#issuecomment-395040346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41565&attempt_id=bcc07add-160f-4364-93e9-1c493666a106)

The following builds were skipped because they don't evaluate on x86_64-darwin: fvwm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
