From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.79.0 -> 0.80.0
Date: Fri, 07 Sep 2018 06:19:25 +0000
Message-ID: <46287.c419335086@nixpkgs.nixlore.dev>
In-Reply-To: <46287@nixpkgs.nixlore.dev>
References: <46287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46287#issuecomment-419335086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46287&attempt_id=06e3dbc5-fdb6-4c1a-afb8-9f19a2806c65)

The following builds were skipped because they don't evaluate on aarch64-linux: flow

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
