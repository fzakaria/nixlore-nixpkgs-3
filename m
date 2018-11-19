From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 10.3.0 -> 10.3.5
Date: Mon, 19 Nov 2018 04:46:40 +0000
Message-ID: <50670.c439770545@nixpkgs.nixlore.dev>
In-Reply-To: <50670@nixpkgs.nixlore.dev>
References: <50670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50670#issuecomment-439770545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50670&attempt_id=33fb5fae-0e59-431b-80aa-df79cc1f7adb)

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
