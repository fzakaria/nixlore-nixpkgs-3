From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 5.1.4 -> 5.2.1
Date: Thu, 01 Nov 2018 19:18:36 +0000
Message-ID: <49609.c435154783@nixpkgs.nixlore.dev>
In-Reply-To: <49609@nixpkgs.nixlore.dev>
References: <49609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49609#issuecomment-435154783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49609&attempt_id=e3006a98-80d8-4d68-8708-d306e1a16be1)

The following builds were skipped because they don't evaluate on aarch64-linux: flyway

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
