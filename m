From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomecast: init at 1.4.0
Date: Sun, 15 Jul 2018 23:11:19 +0000
Message-ID: <43590.c405125434@nixpkgs.nixlore.dev>
In-Reply-To: <43590@nixpkgs.nixlore.dev>
References: <43590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43590#issuecomment-405125434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43590&attempt_id=627d051e-8ca2-4c0b-a0d5-056e0a739168)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnomecast

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
