From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: init at 1.2.1
Date: Wed, 21 Nov 2018 23:09:29 +0000
Message-ID: <50897.c440843272@nixpkgs.nixlore.dev>
In-Reply-To: <50897@nixpkgs.nixlore.dev>
References: <50897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50897#issuecomment-440843272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50897&attempt_id=6e57075e-0a6e-45cd-9e71-90f7b688cced)

The following builds were skipped because they don't evaluate on x86_64-darwin: nordic

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
