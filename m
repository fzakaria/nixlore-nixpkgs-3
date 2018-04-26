From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.4 -> 7.2.5
Date: Thu, 26 Apr 2018 10:20:14 +0000
Message-ID: <39528.c384589279@nixpkgs.nixlore.dev>
In-Reply-To: <39528@nixpkgs.nixlore.dev>
References: <39528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39528#issuecomment-384589279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39528&attempt_id=b535a351-677a-4399-9395-d16effd72ace)

The following builds were skipped because they don't evaluate on aarch64-linux: hhvm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
