From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestorm: 2018.05.03 -> 2018.08.01
Date: Wed, 01 Aug 2018 20:58:54 +0000
Message-ID: <44321.c409720819@nixpkgs.nixlore.dev>
In-Reply-To: <44321@nixpkgs.nixlore.dev>
References: <44321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44321#issuecomment-409720819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44321&attempt_id=22f0805d-172d-4a6b-bc60-c80d8ae2a165)

The following builds were skipped because they don't evaluate on x86_64-darwin: icestorm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
