From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2psf: 1.184 -> 1.185
Date: Fri, 31 Aug 2018 17:54:55 +0000
Message-ID: <45845.c417743034@nixpkgs.nixlore.dev>
In-Reply-To: <45845@nixpkgs.nixlore.dev>
References: <45845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45845#issuecomment-417743034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45845&attempt_id=e11f3909-6e01-421f-87b8-eeba8a09cd9a)

The following builds were skipped because they don't evaluate on x86_64-darwin: gohufont

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
