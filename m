From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fricas: 1.3.3 -> 1.3.4
Date: Thu, 05 Jul 2018 18:24:49 +0000
Message-ID: <43023.c402811685@nixpkgs.nixlore.dev>
In-Reply-To: <43023@nixpkgs.nixlore.dev>
References: <43023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43023#issuecomment-402811685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43023&attempt_id=91b667a2-3923-4e27-bed6-6cd1af71954d)

The following builds were skipped because they don't evaluate on x86_64-darwin: fricas

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
