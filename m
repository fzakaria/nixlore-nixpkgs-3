From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmbios: re-enable python utilities
Date: Mon, 16 Apr 2018 23:02:26 +0000
Message-ID: <39022.c381776805@nixpkgs.nixlore.dev>
In-Reply-To: <39022@nixpkgs.nixlore.dev>
References: <39022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39022#issuecomment-381776805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39022&attempt_id=6254d93f-f096-47df-b6ff-218321df3a89)

The following builds were skipped because they don't evaluate on aarch64-linux: libsmbios

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
