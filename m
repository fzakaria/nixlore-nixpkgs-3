From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spring: Fixed compiling and version bump
Date: Mon, 28 May 2018 21:59:49 +0000
Message-ID: <41153.c392609189@nixpkgs.nixlore.dev>
In-Reply-To: <41153@nixpkgs.nixlore.dev>
References: <41153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41153#issuecomment-392609189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41153&attempt_id=0bb60417-5592-4c09-a22d-c7e1daeb5d3e)

The following builds were skipped because they don't evaluate on x86_64-darwin: spring

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
