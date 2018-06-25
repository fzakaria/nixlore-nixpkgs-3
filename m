From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop: 0.9.514 -> 0.9.516
Date: Mon, 25 Jun 2018 09:21:49 +0000
Message-ID: <42451.c399887960@nixpkgs.nixlore.dev>
In-Reply-To: <42451@nixpkgs.nixlore.dev>
References: <42451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42451#issuecomment-399887960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42451&attempt_id=2defaf47-d224-4325-b9c8-67ed9f8e6214)

The following builds were skipped because they don't evaluate on x86_64-darwin: lollypop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
