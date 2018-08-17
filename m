From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: 0.6.0 -> 0.6.1
Date: Fri, 17 Aug 2018 13:57:08 +0000
Message-ID: <45262.c413874218@nixpkgs.nixlore.dev>
In-Reply-To: <45262@nixpkgs.nixlore.dev>
References: <45262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45262#issuecomment-413874218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45262&attempt_id=4d0ed820-7b5f-44cf-974e-2c5954007f93)

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages.bcc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
