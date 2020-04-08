From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: 0.D -> 0.E
Date: Wed, 08 Apr 2020 02:59:36 +0000
Message-ID: <84261.c610724618@nixpkgs.nixlore.dev>
In-Reply-To: <84261@nixpkgs.nixlore.dev>
References: <84261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84261#issuecomment-610724618
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svenkeidel Thank you for providing me many of useful information. It seems likely to be going okay.

I created [a package plugin interface](/mnacamura/nixpkgs/tree/cdda-mods). You can now define a mod package like [this](https://github.com/mnacamura/nixpkgs/blob/cdda-mods/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix). You can also build games with mods like this:
```nix
cataclysm-dda.withMods (mods: with mods; [ tileset.UndeadPeople ...])
```
To add custom mods, you can do something like
```nix
let
  customMods = self: super: lib.recursiveUpdate super {
    soundpack.AwesomeSounds = cataclysmDDA.buildSoundPack { ... };
  };
in
cataclysm-dda.withMods (mods: with mods.extend customMods; [
  tileset.UndeadPeople
  soundpack.AwesomeSounds
])
```

Comments and suggestions are welcome.
