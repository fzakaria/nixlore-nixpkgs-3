From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: will not run OpenRA mods, due to it failing to detect Mono, even when installed
Date: Wed, 05 Dec 2018 09:23:57 +0000
Message-ID: <51555.c444416623@nixpkgs.nixlore.dev>
In-Reply-To: <51555@nixpkgs.nixlore.dev>
References: <51555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51555#issuecomment-444416623
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I placed 

```nix
  users.users.fusion809.packages = [
    (pkgs.appimage-run.override {
      extraPkgs = p: with p; [ mono ];
    })
  ];
```

immediately under [L73](https://github.com/fusion809/NixOS-configs/blob/master/configuration.nix#L73) of my configuration.nix file and rebuilt with `nixos-rebuild switch --upgrade`. Despite this, I'm still getting this error when trying to run OpenRA mod AppImages.
