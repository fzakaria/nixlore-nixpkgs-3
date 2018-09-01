From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: refactor to fix build on aarch64
Date: Sat, 01 Sep 2018 17:11:34 +0000
Message-ID: <45906.c417873872@nixpkgs.nixlore.dev>
In-Reply-To: <45906@nixpkgs.nixlore.dev>
References: <45906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45906#issuecomment-417873872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45906&attempt_id=d86c00df-91d4-4a4e-aa7b-e05d227130fb)

The following builds were skipped because they don't evaluate on x86_64-darwin: krita

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
