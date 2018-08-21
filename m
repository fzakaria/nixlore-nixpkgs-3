From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serd: 0.28.0 -> 0.30.0
Date: Tue, 21 Aug 2018 18:13:49 +0000
Message-ID: <44687.c414770776@nixpkgs.nixlore.dev>
In-Reply-To: <44687@nixpkgs.nixlore.dev>
References: <44687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44687#issuecomment-414770776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44687&attempt_id=83b22fd7-ffbf-4288-99e2-c5d5e48f6a24)

The following builds were skipped because they don't evaluate on x86_64-darwin: serd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
