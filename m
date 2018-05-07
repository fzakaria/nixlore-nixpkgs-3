From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libofx: 0.9.12 -> 0.9.13
Date: Mon, 07 May 2018 09:04:48 +0000
Message-ID: <40087.c387004814@nixpkgs.nixlore.dev>
In-Reply-To: <40087@nixpkgs.nixlore.dev>
References: <40087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40087#issuecomment-387004814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40087&attempt_id=0c6ceb1a-9f0e-49f1-a263-bada2271779c)

The following builds were skipped because they don't evaluate on x86_64-darwin: libofx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
