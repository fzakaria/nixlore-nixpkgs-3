From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgrid: 3.19.1 -> 3.20
Date: Wed, 27 Jun 2018 22:53:40 +0000
Message-ID: <42680.c400854712@nixpkgs.nixlore.dev>
In-Reply-To: <42680@nixpkgs.nixlore.dev>
References: <42680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42680#issuecomment-400854712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42680&attempt_id=d7c7262f-2590-43d6-b4ee-69b5ea314a32)

The following builds were skipped because they don't evaluate on x86_64-darwin: simgrid

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
