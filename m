From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] click: 0.3.1 -> 0.3.2
Date: Sat, 15 Sep 2018 10:00:24 +0000
Message-ID: <46688.c421548445@nixpkgs.nixlore.dev>
In-Reply-To: <46688@nixpkgs.nixlore.dev>
References: <46688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46688#issuecomment-421548445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46688&attempt_id=6a311720-5793-4926-be32-9c3b7635f217)

The following builds were skipped because they don't evaluate on aarch64-linux: click

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
