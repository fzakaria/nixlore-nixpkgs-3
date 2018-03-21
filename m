From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcmciaUtils: 017 -> 018
Date: Wed, 21 Mar 2018 08:46:30 +0000
Message-ID: <37542.c374867362@nixpkgs.nixlore.dev>
In-Reply-To: <37542@nixpkgs.nixlore.dev>
References: <37542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37542#issuecomment-374867362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37542&attempt_id=eaea3232-a1d4-4b39-83b9-4297ecbecb0f)

The following builds were skipped because they don't evaluate on x86_64-darwin: pcmciaUtils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
