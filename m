From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efl: 1.21.0 -> 1.21.1
Date: Tue, 18 Sep 2018 01:17:18 +0000
Message-ID: <46815.c422221358@nixpkgs.nixlore.dev>
In-Reply-To: <46815@nixpkgs.nixlore.dev>
References: <46815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46815#issuecomment-422221358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46815&attempt_id=0f895126-5f70-4966-bbd7-4de9c10d9a5d)

The following builds were skipped because they don't evaluate on x86_64-darwin: enlightenment.efl, enlightenment.enlightenment, enlightenment.terminology

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
