From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.12.0 -> 3.12.1
Date: Sat, 10 Nov 2018 06:36:35 +0000
Message-ID: <50131.c437562625@nixpkgs.nixlore.dev>
In-Reply-To: <50131@nixpkgs.nixlore.dev>
References: <50131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50131#issuecomment-437562625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50131&attempt_id=83028d79-1768-4a5d-87f6-2e2b8edc5ed6)

The following builds were skipped because they don't evaluate on x86_64-darwin: facter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
