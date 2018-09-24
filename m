From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.6.0 -> 0.6.1
Date: Mon, 24 Sep 2018 18:23:40 +0000
Message-ID: <47286.c424075597@nixpkgs.nixlore.dev>
In-Reply-To: <47286@nixpkgs.nixlore.dev>
References: <47286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47286#issuecomment-424075597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47286&attempt_id=a3941fb0-9cf6-4df7-9d90-8c42b600b31c)

The following builds were skipped because they don't evaluate on x86_64-darwin: clightning

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
