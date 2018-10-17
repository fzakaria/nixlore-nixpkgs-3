From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: Add extraModules config option
Date: Wed, 17 Oct 2018 19:28:54 +0000
Message-ID: <48639.c430758018@nixpkgs.nixlore.dev>
In-Reply-To: <48639@nixpkgs.nixlore.dev>
References: <48639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48639#issuecomment-430758018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48639&attempt_id=7bc58e44-8250-4762-abf1-3e9398d90f05)

The following builds were skipped because they don't evaluate on x86_64-darwin: pulseaudio-modules-bt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
