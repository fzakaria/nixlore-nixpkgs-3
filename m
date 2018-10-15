From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-metacity: init at 3.22.22
Date: Mon, 15 Oct 2018 19:14:24 +0000
Message-ID: <48481.c429978802@nixpkgs.nixlore.dev>
In-Reply-To: <48481@nixpkgs.nixlore.dev>
References: <48481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48481#issuecomment-429978802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48481&attempt_id=6a914675-3ae7-47d6-8b93-7305dc0d594d)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-metacity

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
