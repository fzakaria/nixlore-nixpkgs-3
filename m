From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soulseekqt : refactoring appimage manipulation to be more generic.
Date: Mon, 08 Oct 2018 19:41:46 +0000
Message-ID: <44511.c427955703@nixpkgs.nixlore.dev>
In-Reply-To: <44511@nixpkgs.nixlore.dev>
References: <44511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44511#issuecomment-427955703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44511&attempt_id=07cf5208-011a-4c8b-828e-9d1f2585a7b2)

The following builds were skipped because they don't evaluate on x86_64-darwin: soulseekqt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
