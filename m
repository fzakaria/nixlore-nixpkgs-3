From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc1 -> 2.0.0-rc2
Date: Tue, 17 Apr 2018 19:23:16 +0000
Message-ID: <39077.c382111584@nixpkgs.nixlore.dev>
In-Reply-To: <39077@nixpkgs.nixlore.dev>
References: <39077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39077#issuecomment-382111584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39077&attempt_id=a7d3a0b5-60ec-44e5-9bae-61c39c07b083)

The following builds were skipped because they don't evaluate on x86_64-darwin: freerdp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
