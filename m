From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcsh: patch to fix w/musl
Date: Sat, 09 Jun 2018 08:06:41 +0000
Message-ID: <41740.c395949928@nixpkgs.nixlore.dev>
In-Reply-To: <41740@nixpkgs.nixlore.dev>
References: <41740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41740#issuecomment-395949928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41740&attempt_id=250094de-7e62-4f34-952c-1c2560ce1a2a)

The following builds were skipped because they don't evaluate on x86_64-darwin: tcsh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
