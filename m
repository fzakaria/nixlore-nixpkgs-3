From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.24 -> 1.25
Date: Wed, 08 Aug 2018 21:24:27 +0000
Message-ID: <44727.c411557360@nixpkgs.nixlore.dev>
In-Reply-To: <44727@nixpkgs.nixlore.dev>
References: <44727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44727#issuecomment-411557360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44727&attempt_id=cea131d9-52f9-44b4-b465-9b606eb7976c)

The following builds were skipped because they don't evaluate on x86_64-darwin: meo

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
