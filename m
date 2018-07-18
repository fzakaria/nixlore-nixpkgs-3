From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commandergenius: 2.2.0 -> 2.2.2
Date: Wed, 18 Jul 2018 23:47:23 +0000
Message-ID: <43783.c406108511@nixpkgs.nixlore.dev>
In-Reply-To: <43783@nixpkgs.nixlore.dev>
References: <43783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43783#issuecomment-406108511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43783&attempt_id=c3540e38-a09e-4e00-b2bd-9790babc889b)

The following builds were skipped because they don't evaluate on x86_64-darwin: commandergenius

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
