From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribus: 1.4.6 -> 1.4.7
Date: Mon, 08 Oct 2018 18:21:28 +0000
Message-ID: <47912.c427932577@nixpkgs.nixlore.dev>
In-Reply-To: <47912@nixpkgs.nixlore.dev>
References: <47912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47912#issuecomment-427932577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47912&attempt_id=f5f81853-5fc0-4324-9dd2-8ab06fe89c77)

The following builds were skipped because they don't evaluate on x86_64-darwin: scribus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
