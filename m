From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi: implement `kodiWithPlugins`, add more plugins
Date: Fri, 07 Sep 2018 12:00:39 +0000
Message-ID: <46196.c419417831@nixpkgs.nixlore.dev>
In-Reply-To: <46196@nixpkgs.nixlore.dev>
References: <46196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46196#issuecomment-419417831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46196&attempt_id=8a4ebe50-43c4-4328-a453-15eb50e6a938)

The following builds were skipped because they don't evaluate on aarch64-linux: kodi, kodiPlugins.steam-launcher

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
