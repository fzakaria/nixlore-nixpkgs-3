From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 0.5 -> 5.0
Date: Thu, 16 Aug 2018 10:32:14 +0000
Message-ID: <45099.c413499935@nixpkgs.nixlore.dev>
In-Reply-To: <45099@nixpkgs.nixlore.dev>
References: <45099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45099#issuecomment-413499935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45099&attempt_id=509decb0-426f-464d-810c-d2859c8f0ab2)

The following builds were skipped because they don't evaluate on x86_64-darwin: granite, transporter, regextester, nasc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
