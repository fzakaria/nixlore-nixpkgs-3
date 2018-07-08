From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-configtool: 0.4.9 -> 0.4.10
Date: Sun, 08 Jul 2018 09:36:34 +0000
Message-ID: <43203.c403275334@nixpkgs.nixlore.dev>
In-Reply-To: <43203@nixpkgs.nixlore.dev>
References: <43203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43203#issuecomment-403275334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43203&attempt_id=c57b9ba5-8b90-402f-8166-7e47ce0f85f2)

The following builds were skipped because they don't evaluate on x86_64-darwin: fcitx-configtool

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
