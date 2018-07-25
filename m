From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaxg: init at 2018-07-20
Date: Wed, 25 Jul 2018 04:47:00 +0000
Message-ID: <43866.c407631931@nixpkgs.nixlore.dev>
In-Reply-To: <43866@nixpkgs.nixlore.dev>
References: <43866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43866#issuecomment-407631931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43866&attempt_id=a9dce4e0-e26b-4f05-b1ac-9f16a14b594d)

The following builds were skipped because they don't evaluate on x86_64-darwin: yaxg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
