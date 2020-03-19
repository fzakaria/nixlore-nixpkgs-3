From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts: provide opentype files for X11 bitmap fonts
Date: Thu, 19 Mar 2020 09:05:37 +0000
Message-ID: <75160.c601066677@nixpkgs.nixlore.dev>
In-Reply-To: <75160@nixpkgs.nixlore.dev>
References: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160#issuecomment-601066677
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can install the unstable fonts easily:

`$ nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable`

and in configuration.nix
```nix
{
    fonts.fonts = 
      let unstable = import <nixos-unstable> { };
      in [ unstable.uw-ttyp0.otb ];
}
```
