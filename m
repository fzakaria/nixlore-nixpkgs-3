From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Wed, 26 Apr 2023 17:30:52 +0000
Message-ID: <73323.c1523801257@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1523801257
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if you want to rely on my module, of course you can technically, but I may break your config by accident if I change something on my config.
I would recommend to just copy that, make it import it as a module (like you import mine) and then you do not have to play around with flakes. If you want to keep a reference to my config and/or to this issue, in case you want to revisit it later.

Technical wise you are doing everything okay (beside that i should properly export the module, so that it gets more usable).
~If you really want to depend on my config, i should change my flake in a way that i export those modules explicitly, so that I can still move it around. If you prefer that please let me know.~

edit: 
i am now exposing that module now properly anyways. so you should now be able to import it as instead referencing my structure as path

```nix 
  imports = [
    proton-overlay.nixosModules.steam-compat-tools
  ];
```

Let me know if that does not work.

PS: the proton package gets autoupdated by a Github action, so you may have to reselect that after updates in steam.
