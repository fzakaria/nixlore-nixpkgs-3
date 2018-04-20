From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpid: 2.0.28 -> 2.0.29
Date: Fri, 20 Apr 2018 18:28:07 +0000
Message-ID: <39270.c383183085@nixpkgs.nixlore.dev>
In-Reply-To: <39270@nixpkgs.nixlore.dev>
References: <39270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39270#issuecomment-383183085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39270&attempt_id=87cdb37c-37f5-455b-94aa-b73e222f74ad)

The following builds were skipped because they don't evaluate on x86_64-darwin: acpid

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
