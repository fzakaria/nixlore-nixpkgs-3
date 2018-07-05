From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.10.1 -> 0.11.2
Date: Thu, 05 Jul 2018 16:37:50 +0000
Message-ID: <43076.c402782184@nixpkgs.nixlore.dev>
In-Reply-To: <43076@nixpkgs.nixlore.dev>
References: <43076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43076#issuecomment-402782184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43076&attempt_id=be657aac-ab4f-4fe0-a3e5-75c89b747895)

The following builds were skipped because they don't evaluate on x86_64-darwin: kitty

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
