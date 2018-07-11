From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.1.7 -> 3.2
Date: Wed, 11 Jul 2018 05:20:29 +0000
Message-ID: <43323.c404048258@nixpkgs.nixlore.dev>
In-Reply-To: <43323@nixpkgs.nixlore.dev>
References: <43323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43323#issuecomment-404048258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43323&attempt_id=8adaea57-525c-46c2-b8df-1cb821ce24f7)

The following builds were skipped because they don't evaluate on x86_64-darwin: shairport-sync

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
