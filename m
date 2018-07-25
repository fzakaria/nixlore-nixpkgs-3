From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] urbit: 0.4.5 -> 0.6.0
Date: Wed, 25 Jul 2018 19:21:40 +0000
Message-ID: <43799.c407866491@nixpkgs.nixlore.dev>
In-Reply-To: <43799@nixpkgs.nixlore.dev>
References: <43799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43799#issuecomment-407866491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43799&attempt_id=afe5bcfb-2af3-482c-a2ba-bcc3200a4a52)

The following builds were skipped because they don't evaluate on x86_64-darwin: urbit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
