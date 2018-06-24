From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.05.00 -> 18.06.02
Date: Sun, 24 Jun 2018 07:47:00 +0000
Message-ID: <42503.c399736886@nixpkgs.nixlore.dev>
In-Reply-To: <42503@nixpkgs.nixlore.dev>
References: <42503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42503#issuecomment-399736886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42503&attempt_id=57cc47ba-fe89-4677-bd74-96af39a375ff)

The following builds were skipped because they don't evaluate on x86_64-darwin: fwts

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
