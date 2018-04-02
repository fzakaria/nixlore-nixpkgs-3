From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.21 -> 1.22
Date: Mon, 02 Apr 2018 13:42:22 +0000
Message-ID: <38331.c377931521@nixpkgs.nixlore.dev>
In-Reply-To: <38331@nixpkgs.nixlore.dev>
References: <38331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38331#issuecomment-377931521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38331&attempt_id=1f067f65-d462-4774-83ed-563e3fa48350)

The following builds were skipped because they don't evaluate on x86_64-darwin: veracrypt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
