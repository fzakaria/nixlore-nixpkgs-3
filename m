From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement permittedUnfreePackages
Date: Sun, 24 Oct 2021 16:07:34 +0000
Message-ID: <55674.c950350916@nixpkgs.nixlore.dev>
In-Reply-To: <55674@nixpkgs.nixlore.dev>
References: <55674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55674#issuecomment-950350916
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meanwhile, this works

```nix
{
# allow ALL unfree packages
#nixpkgs.config.allowUnfree = true;

# allow some unfree packages
nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
  "osu-lazer"
  "flashplayer"
  "vscode"
  "cnijfilter2" # canon printer
  "font-bh-lucidatypewriter-75dpi" # https://github.com/NixOS/nixpkgs/issues/99014
  "corefonts"
];
}
```

via https://discourse.nixos.org/t/cant-make-allowunfreepredicate-in-configuration-nix/10882/3
