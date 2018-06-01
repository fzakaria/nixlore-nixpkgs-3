From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: init at 2.1.1
Date: Fri, 01 Jun 2018 21:15:59 +0000
Message-ID: <41287.c394011177@nixpkgs.nixlore.dev>
In-Reply-To: <41287@nixpkgs.nixlore.dev>
References: <41287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41287#issuecomment-394011177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41287&attempt_id=86288c58-320f-4f08-a2d9-de22f5d291be)

The following builds were skipped because they don't evaluate on x86_64-darwin: barrier

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
