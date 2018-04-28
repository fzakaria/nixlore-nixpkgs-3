From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] KDE: Add KMyMoney
Date: Sat, 28 Apr 2018 11:03:03 +0000
Message-ID: <39647.c385166351@nixpkgs.nixlore.dev>
In-Reply-To: <39647@nixpkgs.nixlore.dev>
References: <39647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39647#issuecomment-385166351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39647&attempt_id=b2bbc905-f344-47c7-88bf-bf2eb3358e36)

The following builds were skipped because they don't evaluate on x86_64-darwin: kmymoney, mpir

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
