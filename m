From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: 1.3.0 -> 1.3.1
Date: Wed, 06 Jun 2018 09:07:51 +0000
Message-ID: <41551.c394999755@nixpkgs.nixlore.dev>
In-Reply-To: <41551@nixpkgs.nixlore.dev>
References: <41551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41551#issuecomment-394999755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41551&attempt_id=e2f40627-ed18-45a8-954c-71030ab86128)

The following builds were skipped because they don't evaluate on x86_64-darwin: kdeconnect

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
