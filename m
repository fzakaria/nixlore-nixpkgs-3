From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: 4.10.0 -> 4.10.1
Date: Sun, 24 Jun 2018 04:53:00 +0000
Message-ID: <42489.c399729202@nixpkgs.nixlore.dev>
In-Reply-To: <42489@nixpkgs.nixlore.dev>
References: <42489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42489#issuecomment-399729202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42489&attempt_id=d8d61eea-2969-4f46-b31a-5c47a39aa16e)

The following builds were skipped because they don't evaluate on x86_64-darwin: libpfm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
