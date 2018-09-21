From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: add dependency on mesa_noglu.dev
Date: Fri, 21 Sep 2018 15:28:29 +0000
Message-ID: <47132.c423573774@nixpkgs.nixlore.dev>
In-Reply-To: <47132@nixpkgs.nixlore.dev>
References: <47132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47132#issuecomment-423573774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47132&attempt_id=798c1abb-9956-48ae-8611-bbd6bd789f22)

The following builds were skipped because they don't evaluate on x86_64-darwin: enlightenment.rage

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
