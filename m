From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-prompt: 0.11.1 -> 0.11.2
Date: Sun, 08 Jul 2018 07:55:41 +0000
Message-ID: <43194.c403269979@nixpkgs.nixlore.dev>
In-Reply-To: <43194@nixpkgs.nixlore.dev>
References: <43194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43194#issuecomment-403269979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43194&attempt_id=9896e881-4401-4548-93c0-c7f3e53b0558)

The following builds were skipped because they don't evaluate on x86_64-darwin: http-prompt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
