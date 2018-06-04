From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.vinagre: fix build
Date: Mon, 04 Jun 2018 14:39:32 +0000
Message-ID: <41449.c394378451@nixpkgs.nixlore.dev>
In-Reply-To: <41449@nixpkgs.nixlore.dev>
References: <41449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41449#issuecomment-394378451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41449&attempt_id=4d011c26-69df-4a4a-acfc-2f3de7baaead)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.vinagre

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
