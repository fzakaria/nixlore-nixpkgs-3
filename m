From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.22.3 -> 0.22.5
Date: Tue, 05 Jun 2018 15:28:39 +0000
Message-ID: <41484.c394753484@nixpkgs.nixlore.dev>
In-Reply-To: <41484@nixpkgs.nixlore.dev>
References: <41484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41484#issuecomment-394753484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41484&attempt_id=a6f4257a-d266-4c51-b3f6-0cc2747e9321)

The following builds were skipped because they don't evaluate on aarch64-linux: ponyc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
