From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] taffybar: unbreak package by default
Date: Thu, 11 Apr 2019 12:40:31 +0000
Message-ID: <59305.r225507529@nixpkgs.nixlore.dev>
In-Reply-To: <59305@nixpkgs.nixlore.dev>
References: <59305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59305#pullrequestreview-225507529
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I'm doing something wrong, but at least ofBorg still refuses to build taffy bar

```
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.
```
