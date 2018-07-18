From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: 3.3.0 -> 3.3.2
Date: Wed, 18 Jul 2018 22:14:57 +0000
Message-ID: <43771.c406091263@nixpkgs.nixlore.dev>
In-Reply-To: <43771@nixpkgs.nixlore.dev>
References: <43771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43771#issuecomment-406091263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43771&attempt_id=0bf8afb1-5b94-4a94-bf79-fe49f772341b)

The following builds were skipped because they don't evaluate on x86_64-darwin: guake

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
