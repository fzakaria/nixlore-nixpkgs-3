From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teeworlds: 0.6.4 -> 0.6.5
Date: Tue, 16 Oct 2018 07:04:04 +0000
Message-ID: <48528.c430124490@nixpkgs.nixlore.dev>
In-Reply-To: <48528@nixpkgs.nixlore.dev>
References: <48528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48528#issuecomment-430124490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48528&attempt_id=df6f37a5-431e-4c6c-9256-f037b67cf01c)

The following builds were skipped because they don't evaluate on x86_64-darwin: teeworlds

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
