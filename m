From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoman: init at 3.4.0
Date: Fri, 24 Aug 2018 22:33:10 +0000
Message-ID: <45570.c415899583@nixpkgs.nixlore.dev>
In-Reply-To: <45570@nixpkgs.nixlore.dev>
References: <45570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45570#issuecomment-415899583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45570&attempt_id=dd13d45c-1d1e-4ef3-9d10-5ae706a6c4f8)

The following builds were skipped because they don't evaluate on x86_64-darwin: todoman

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
