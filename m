From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaws: 2.0.5 -> 2.0.6
Date: Tue, 03 Jul 2018 21:29:25 +0000
Message-ID: <42945.c402297425@nixpkgs.nixlore.dev>
In-Reply-To: <42945@nixpkgs.nixlore.dev>
References: <42945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42945#issuecomment-402297425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42945&attempt_id=4a4069c4-643a-4ca7-bf4f-7eaf146faa97)

The following builds were skipped because they don't evaluate on x86_64-darwin: yaws

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
