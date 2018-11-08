From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-what: 1.18 -> 1.19
Date: Thu, 08 Nov 2018 15:44:26 +0000
Message-ID: <49909.c437042419@nixpkgs.nixlore.dev>
In-Reply-To: <49909@nixpkgs.nixlore.dev>
References: <49909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49909#issuecomment-437042419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49909&attempt_id=e01b7b01-6ebd-40a4-90c7-e042ff4f4136)

The following builds were skipped because they don't evaluate on x86_64-darwin: virt-what

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
