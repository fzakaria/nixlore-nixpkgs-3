From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-terminal: 1.20.0 -> 1.20.1
Date: Sun, 24 Jun 2018 04:52:35 +0000
Message-ID: <42485.c399729168@nixpkgs.nixlore.dev>
In-Reply-To: <42485@nixpkgs.nixlore.dev>
References: <42485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42485#issuecomment-399729168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42485&attempt_id=981bb6e3-3ea2-4427-8732-722fc5be08a5)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-terminal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
