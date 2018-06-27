From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.5.0 -> 18.6.0
Date: Wed, 27 Jun 2018 20:40:01 +0000
Message-ID: <42674.c400821621@nixpkgs.nixlore.dev>
In-Reply-To: <42674@nixpkgs.nixlore.dev>
References: <42674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42674#issuecomment-400821621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42674&attempt_id=0814ccd8-9a5d-44e7-974d-eb1c08e18968)

The following builds were skipped because they don't evaluate on x86_64-darwin: smplayer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
