From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxplugins-lv2: init at 0.5
Date: Wed, 31 Oct 2018 17:33:56 +0000
Message-ID: <48847.c434779131@nixpkgs.nixlore.dev>
In-Reply-To: <48847@nixpkgs.nixlore.dev>
References: <48847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48847#issuecomment-434779131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48847&attempt_id=5419cb5c-36be-4e16-8d82-ab04ee487386)

The following builds were skipped because they don't evaluate on x86_64-darwin: gxplugins-lv2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
