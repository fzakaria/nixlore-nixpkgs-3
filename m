From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: 0.6.1 -> 0.7.0
Date: Fri, 26 Oct 2018 08:22:02 +0000
Message-ID: <49135.c433328229@nixpkgs.nixlore.dev>
In-Reply-To: <49135@nixpkgs.nixlore.dev>
References: <49135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49135#issuecomment-433328229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49135&attempt_id=a5291571-97a2-4f6e-9db4-9873623d50cb)

The following builds were skipped because they don't evaluate on x86_64-darwin: soapysdr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
