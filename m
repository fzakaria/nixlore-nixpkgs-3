From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimon-ng: 1.1.4 -> 1.1.5
Date: Fri, 20 Apr 2018 09:52:32 +0000
Message-ID: <39215.c383046749@nixpkgs.nixlore.dev>
In-Reply-To: <39215@nixpkgs.nixlore.dev>
References: <39215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39215#issuecomment-383046749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39215&attempt_id=e3597f03-f5c8-4427-99a9-7c5c18c0f6af)

The following builds were skipped because they don't evaluate on x86_64-darwin: multimon-ng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
