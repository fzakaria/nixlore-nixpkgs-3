From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easysnap: 2018-10-28 -> 2018-11-20
Date: Wed, 21 Nov 2018 09:27:11 +0000
Message-ID: <50830.c440594802@nixpkgs.nixlore.dev>
In-Reply-To: <50830@nixpkgs.nixlore.dev>
References: <50830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50830#issuecomment-440594802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50830&attempt_id=ede7ea86-ee77-4217-a1ee-ce65dc042b11)

The following builds were skipped because they don't evaluate on x86_64-darwin: easysnap

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
