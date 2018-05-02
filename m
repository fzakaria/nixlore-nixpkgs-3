From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnetfilter_conntrack: 1.0.6 -> 1.0.7
Date: Wed, 02 May 2018 21:15:43 +0000
Message-ID: <39884.c386123891@nixpkgs.nixlore.dev>
In-Reply-To: <39884@nixpkgs.nixlore.dev>
References: <39884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39884#issuecomment-386123891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39884&attempt_id=27442ff2-183f-4d28-8ca0-566d2007acc6)

The following builds were skipped because they don't evaluate on x86_64-darwin: libnetfilter_conntrack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
