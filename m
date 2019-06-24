From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC needs libaacs for encrypted Blu Ray
Date: Mon, 24 Jun 2019 14:31:03 +0000
Message-ID: <63641.c505035649@nixpkgs.nixlore.dev>
In-Reply-To: <63641@nixpkgs.nixlore.dev>
References: <63641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63641#issuecomment-505035649
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, Thanks, I figured it was something like that. Is the "right" way to enable the `withFoo` parameters something like the following, or is there an even simpler way?
``` nix
let
  libbluray = callPackage pkgs.libbluray { 
    withAACS = true; 
    withBDPlus = true;  
    libaacs = pkgs.libaacs; 
    libbdplus = pkgs.libbdplus;
  };
  vlc = callPackage pkgs.vlc { libbluray = libbluray; };
in
{
  environment.systemPackages = [ vlc ];
}
```
That's probably wrong in a lot of ways, I can't test right now. But the `overlays` route is definitely less verbose than my guess above so I hope there's a better way.
