From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: 2.0.17 -> 2.0.17.1
Date: Wed, 11 Jul 2018 04:32:41 +0000
Message-ID: <43317.c404042033@nixpkgs.nixlore.dev>
In-Reply-To: <43317@nixpkgs.nixlore.dev>
References: <43317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43317#issuecomment-404042033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43317&attempt_id=d3286a87-6774-40be-94bb-c56d5fc1bf5b)

The following builds were skipped because they don't evaluate on x86_64-darwin: uwsgi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
