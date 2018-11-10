From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyx: 0.1.4 -> 0.1.5
Date: Sat, 10 Nov 2018 09:39:44 +0000
Message-ID: <50084.c437571449@nixpkgs.nixlore.dev>
In-Reply-To: <50084@nixpkgs.nixlore.dev>
References: <50084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50084#issuecomment-437571449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50084&attempt_id=b76383aa-d44c-4e22-8385-717c476c7e86)

The following builds were skipped because they don't evaluate on x86_64-darwin: hyx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
