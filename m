From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 6.2.5 -> 6.3.0
Date: Mon, 17 Sep 2018 09:44:20 +0000
Message-ID: <46771.c421947085@nixpkgs.nixlore.dev>
In-Reply-To: <46771@nixpkgs.nixlore.dev>
References: <46771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46771#issuecomment-421947085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46771&attempt_id=efdcbc11-0521-4cc3-ab7a-3e4901806cba)

The following builds were skipped because they don't evaluate on x86_64-darwin: postman

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
