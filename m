From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.11-c -> 2.12.c
Date: Tue, 02 Oct 2018 19:01:31 +0000
Message-ID: <47674.c426392476@nixpkgs.nixlore.dev>
In-Reply-To: <47674@nixpkgs.nixlore.dev>
References: <47674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47674#issuecomment-426392476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47674&attempt_id=a71c5298-85a5-4ed4-9bce-9c576667d9fc)

The following builds were skipped because they don't evaluate on aarch64-linux: i3lock-color, i3lock-fancy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
