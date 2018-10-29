From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 11.4.0 -> 11.4.3
Date: Mon, 29 Oct 2018 19:05:34 +0000
Message-ID: <49418.c434039709@nixpkgs.nixlore.dev>
In-Reply-To: <49418@nixpkgs.nixlore.dev>
References: <49418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49418#issuecomment-434039709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49418&attempt_id=3468d60f-4f03-482c-833e-da291ed28121)

The following builds were skipped because they don't evaluate on x86_64-darwin: gitlab

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
