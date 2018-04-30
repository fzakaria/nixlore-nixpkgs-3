From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uget-integrator: init at 1.0.0
Date: Mon, 30 Apr 2018 03:04:56 +0000
Message-ID: <39701.c385305491@nixpkgs.nixlore.dev>
In-Reply-To: <39701@nixpkgs.nixlore.dev>
References: <39701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39701#issuecomment-385305491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39701&attempt_id=49df6af4-120c-4723-b28a-f096089bd4ac)

The following builds were skipped because they don't evaluate on x86_64-darwin: uget-integrator

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
