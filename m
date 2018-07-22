From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: 1.6.62 -> 1.6.63
Date: Sun, 22 Jul 2018 06:40:45 +0000
Message-ID: <43921.c406844962@nixpkgs.nixlore.dev>
In-Reply-To: <43921@nixpkgs.nixlore.dev>
References: <43921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43921#issuecomment-406844962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43921&attempt_id=ba98ef20-85d9-49c7-b14f-155043d4eb06)

The following builds were skipped because they don't evaluate on x86_64-darwin: blender

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
