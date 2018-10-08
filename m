From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soulseekqt : refactoring appimage manipulation to be more generic.
Date: Mon, 08 Oct 2018 18:54:10 +0000
Message-ID: <44511.c427942572@nixpkgs.nixlore.dev>
In-Reply-To: <44511@nixpkgs.nixlore.dev>
References: <44511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44511#issuecomment-427942572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44511&attempt_id=aca96534-efec-41df-b45d-e2a54644fd70)

The following builds were skipped because they don't evaluate on x86_64-linux: soulseekqt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
