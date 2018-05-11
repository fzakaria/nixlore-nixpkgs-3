From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobcat: 4.07.00 -> 4.08.03
Date: Fri, 11 May 2018 16:26:24 +0000
Message-ID: <40368.c388414491@nixpkgs.nixlore.dev>
In-Reply-To: <40368@nixpkgs.nixlore.dev>
References: <40368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40368#issuecomment-388414491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40368&attempt_id=eeb4d4d1-f69b-4c98-bc07-d68cd5f3f082)

The following builds were skipped because they don't evaluate on x86_64-darwin: bobcat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
