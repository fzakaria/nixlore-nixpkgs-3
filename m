From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkwave: 3.3.94 -> 3.3.95
Date: Tue, 16 Oct 2018 04:35:54 +0000
Message-ID: <48509.c430097812@nixpkgs.nixlore.dev>
In-Reply-To: <48509@nixpkgs.nixlore.dev>
References: <48509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48509#issuecomment-430097812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48509&attempt_id=a33445e7-64d6-4619-9440-2540c6677553)

The following builds were skipped because they don't evaluate on x86_64-darwin: gtkwave

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
