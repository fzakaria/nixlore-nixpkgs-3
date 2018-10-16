From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.13.9 -> 1.13.10
Date: Tue, 16 Oct 2018 11:58:04 +0000
Message-ID: <48556.c430209507@nixpkgs.nixlore.dev>
In-Reply-To: <48556@nixpkgs.nixlore.dev>
References: <48556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48556#issuecomment-430209507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48556&attempt_id=14b8def5-6768-4c0f-bdc7-84e8bb7a88ea)

The following builds were skipped because they don't evaluate on x86_64-darwin: bindfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
