From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Thu, 02 Aug 2018 18:24:21 +0000
Message-ID: <43127.c410022717@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-410022717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43127&attempt_id=969f30c9-dc1b-4b65-8c36-f321ae77312c)

The following builds were skipped because they don't evaluate on x86_64-darwin: polkit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
