From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcc: init unstable at 2018-04-05
Date: Wed, 04 Jul 2018 11:34:44 +0000
Message-ID: <43014.c402452429@nixpkgs.nixlore.dev>
In-Reply-To: <43014@nixpkgs.nixlore.dev>
References: <43014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43014#issuecomment-402452429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43014&attempt_id=a30bfce6-d309-4bb0-900d-2c0895849f6b)

The following builds were skipped because they don't evaluate on x86_64-darwin: wcc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
