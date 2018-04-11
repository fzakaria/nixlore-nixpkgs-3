From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build more commands from Apple's system_cmds
Date: Wed, 11 Apr 2018 03:38:20 +0000
Message-ID: <38715.c380316822@nixpkgs.nixlore.dev>
In-Reply-To: <38715@nixpkgs.nixlore.dev>
References: <38715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38715#issuecomment-380316822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38715&attempt_id=7f955cfd-6e71-4935-bc58-4df80622f66d)

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.system_cmds

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
