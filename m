From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-browser-integration does not work with Firefox
Date: Sat, 19 Jan 2019 14:36:10 +0000
Message-ID: <51020.c455785624@nixpkgs.nixlore.dev>
In-Reply-To: <51020@nixpkgs.nixlore.dev>
References: <51020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51020#issuecomment-455785624
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m on
```
nixos https://nixos.org/channels/nixos-18.09
```

and use the following relevant parts in `configuration.nix`:

```nix
{
  nixpkgs.config.firefox.enablePlasmaBrowserIntegration = true;
  environment.systemPackages = with pkgs;
  [ 
    xdg-desktop-portal-kde
    plasma-browser-integration
    firefox-bin
  ];
}
```
