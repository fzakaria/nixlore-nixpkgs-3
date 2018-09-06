From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcapfix: 1.1.1 -> 1.1.2
Date: Thu, 06 Sep 2018 22:55:11 +0000
Message-ID: <46223.c419267659@nixpkgs.nixlore.dev>
In-Reply-To: <46223@nixpkgs.nixlore.dev>
References: <46223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46223#issuecomment-419267659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46223&attempt_id=be4810a8-0373-4616-9830-288342e4a768)

The following builds were skipped because they don't evaluate on x86_64-darwin: pcapfix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
