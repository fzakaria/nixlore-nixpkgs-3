From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 2.4.1 -> 2.4.2
Date: Sun, 25 Mar 2018 20:00:57 +0000
Message-ID: <37788.c375998775@nixpkgs.nixlore.dev>
In-Reply-To: <37788@nixpkgs.nixlore.dev>
References: <37788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37788#issuecomment-375998775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37788&attempt_id=058e9e6e-7a26-4a1a-9245-d11320a52060)

The following builds were skipped because they don't evaluate on x86_64-darwin: darktable

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
