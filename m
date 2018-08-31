From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at: 3.1.20 -> 3.1.23
Date: Fri, 31 Aug 2018 06:04:08 +0000
Message-ID: <45847.c417561305@nixpkgs.nixlore.dev>
In-Reply-To: <45847@nixpkgs.nixlore.dev>
References: <45847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45847#issuecomment-417561305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45847&attempt_id=0ea5e072-df13-470c-a6a3-e698e7698262)

The following builds were skipped because they don't evaluate on x86_64-darwin: at

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
