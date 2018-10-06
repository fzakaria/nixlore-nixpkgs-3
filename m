From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] oraclejdk8psu: mark as insecure
Date: Sat, 06 Oct 2018 09:46:46 +0000
Message-ID: <47959.c427560758@nixpkgs.nixlore.dev>
In-Reply-To: <47959@nixpkgs.nixlore.dev>
References: <47959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47959#issuecomment-427560758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47959&attempt_id=006eed87-0fd4-4b8f-9ed6-2a4bdafd17ca)

The following builds were skipped because they don't evaluate on aarch64-linux: oraclejdk8psu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
