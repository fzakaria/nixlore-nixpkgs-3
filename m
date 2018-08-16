From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellarium: 0.18.1 -> 0.18.2
Date: Thu, 16 Aug 2018 19:14:59 +0000
Message-ID: <45134.c413654768@nixpkgs.nixlore.dev>
In-Reply-To: <45134@nixpkgs.nixlore.dev>
References: <45134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45134#issuecomment-413654768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45134&attempt_id=65757f7e-95e7-4850-9593-34ed989f6e46)

The following builds were skipped because they don't evaluate on x86_64-darwin: stellarium

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
