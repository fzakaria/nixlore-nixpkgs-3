From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello-unfree: init at 1.0
Date: Sat, 09 Jun 2018 18:48:36 +0000
Message-ID: <41763.c395990672@nixpkgs.nixlore.dev>
In-Reply-To: <41763@nixpkgs.nixlore.dev>
References: <41763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41763#issuecomment-395990672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41763&attempt_id=c07c24ec-08b3-4233-86bc-f768774ab3ab)

The following builds were skipped because they don't evaluate on x86_64-linux: hello-unfree

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
