From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 15.2 -> 16.0
Date: Sat, 15 Sep 2018 00:14:13 +0000
Message-ID: <46567.c421515046@nixpkgs.nixlore.dev>
In-Reply-To: <46567@nixpkgs.nixlore.dev>
References: <46567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46567#issuecomment-421515046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46567&attempt_id=1aef5e76-5bcd-4df7-bbc1-6894e320dc52)

The following builds were skipped because they don't evaluate on x86_64-darwin: nano-wallet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
