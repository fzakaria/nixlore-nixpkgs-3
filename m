From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: 7.2 -> 8.1 (libxc 3.0.1 -> 4.2.3)
Date: Fri, 13 Jul 2018 22:19:31 +0000
Message-ID: <43484.c404968021@nixpkgs.nixlore.dev>
In-Reply-To: <43484@nixpkgs.nixlore.dev>
References: <43484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43484#issuecomment-404968021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43484&attempt_id=4e31ab0d-22b3-44b8-9861-4eca09f2579d)

The following builds were skipped because they don't evaluate on x86_64-darwin: libxc, octopus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
