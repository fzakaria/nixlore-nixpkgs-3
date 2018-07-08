From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-applets: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 05:18:59 +0000
Message-ID: <43176.c403263301@nixpkgs.nixlore.dev>
In-Reply-To: <43176@nixpkgs.nixlore.dev>
References: <43176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43176#issuecomment-403263301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43176&attempt_id=862924f4-814f-4691-998d-e3da63c6200a)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-applets

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
