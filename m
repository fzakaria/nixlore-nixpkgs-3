From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inadyn: 2.3.1 -> 2.4
Date: Fri, 24 Aug 2018 11:23:24 +0000
Message-ID: <45573.c415730912@nixpkgs.nixlore.dev>
In-Reply-To: <45573@nixpkgs.nixlore.dev>
References: <45573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45573#issuecomment-415730912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45573&attempt_id=c6fe9a2c-0ae1-4d73-a51b-937bf3b910df)

The following builds were skipped because they don't evaluate on x86_64-darwin: inadyn

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
