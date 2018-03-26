From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.17.0.2 -> 8.18.0.6
Date: Mon, 26 Mar 2018 11:46:08 +0000
Message-ID: <37858.c376138117@nixpkgs.nixlore.dev>
In-Reply-To: <37858@nixpkgs.nixlore.dev>
References: <37858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37858#issuecomment-376138117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37858&attempt_id=239d73b5-69ec-490e-8962-42a0ed7614e5)

The following builds were skipped because they don't evaluate on x86_64-linux: skypeforlinux

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
