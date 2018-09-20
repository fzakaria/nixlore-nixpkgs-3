From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 10.1.10 -> 10.3.0
Date: Thu, 20 Sep 2018 21:26:04 +0000
Message-ID: <46921.c423338840@nixpkgs.nixlore.dev>
In-Reply-To: <46921@nixpkgs.nixlore.dev>
References: <46921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46921#issuecomment-423338840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46921&attempt_id=af440c33-85e8-4c39-b207-0de61d7d0aed)

The following builds were skipped because they don't evaluate on aarch64-linux: open-vm-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
