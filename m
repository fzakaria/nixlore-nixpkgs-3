From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: switch to binutils-unwrapped
Date: Mon, 13 Aug 2018 21:30:44 +0000
Message-ID: <44881.c412671621@nixpkgs.nixlore.dev>
In-Reply-To: <44881@nixpkgs.nixlore.dev>
References: <44881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44881#issuecomment-412671621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44881&attempt_id=7e0f354e-6663-49e3-8724-9c36aa9ace50)

The following builds were skipped because they don't evaluate on x86_64-darwin: checksec

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
