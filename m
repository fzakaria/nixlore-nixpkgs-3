From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.1.3 -> 4.1.4
Date: Mon, 03 Sep 2018 20:12:13 +0000
Message-ID: <45984.c418186805@nixpkgs.nixlore.dev>
In-Reply-To: <45984@nixpkgs.nixlore.dev>
References: <45984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45984#issuecomment-418186805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45984&attempt_id=11f8ecee-38b5-4caa-8376-7471c193d81c)

The following builds were skipped because they don't evaluate on x86_64-darwin: pdns-recursor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
