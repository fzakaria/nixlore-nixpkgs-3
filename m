From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undervolt: 2.8 -> 2.9
Date: Wed, 19 Sep 2018 19:42:31 +0000
Message-ID: <46911.c422933254@nixpkgs.nixlore.dev>
In-Reply-To: <46911@nixpkgs.nixlore.dev>
References: <46911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46911#issuecomment-422933254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46911&attempt_id=71108c0e-781c-4b24-89b7-2ff40febd4c8)

The following builds were skipped because they don't evaluate on x86_64-darwin: undervolt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
