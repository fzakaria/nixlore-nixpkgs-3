From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Factorio: 0.13.8 -> 0.13.13, mod support
Date: Thu, 04 Aug 2016 00:13:52 +0000
Message-ID: <17479.c237414008@nixpkgs.nixlore.dev>
In-Reply-To: <17479@nixpkgs.nixlore.dev>
References: <17479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17479#issuecomment-237414008
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't really think there would be much of an audience for this, but in case there is, I'll try to make using this changeset a little less abstruse. To that end, I've added the sample mods I mentioned I omitted as a third commit. It's temporary and hardly complete, but can serve as a template for adding one's own mod list.

The final piece is what you would put in configuration.nix, for the headless server:
```
 services.factorio = {
    enable = true;
    saveName = "bobs";
    autosave-interval = 60;
    mods = with pkgs.factorio-mods; [
      bobassembly
      bobconfig
      bobelectronics
      bobenemies
      bobgreenhouse
      bobinserters
      boblibrary
      boblogistics
      bobmining
      bobmodules
      bobores
      bobplates
      bobpower
      bobrevamp
      bobtech
      bobtechsave
      bobwarfare
    ];
  };
```
You can also put something similar in `.nixpkgs/config.nix`, then `nix-build -A factorio`:
```
pkgs: {
  packageOverrides = pkgs: {
      factorio = pkgs.factorio.override {
        username = "yourlogin"; password = "yourpwd";
        mods = with pkgs.factorio-mods.override { }; [
          bobassembly
          bobconfig
          bobelectronics
          bobenemies
          bobgreenhouse
          bobinserters
          boblibrary
          boblogistics
          bobmining
          bobmodules
          bobores
          bobplates
          bobpower
          bobrevamp
          bobtech
          bobtechsave
          bobwarfare
        ];
      };
  }
}
```
Now, you can connect using `./result/bin/factorio` to the server running the same mods list, without the need to fiddle with the buggy and cumbersome mod manager.

That should be all the info necessary to use this. I hesitate to make a blog post anywhere, as again, this is temporary, mostly because maintaining the mods derivations in this repository is untenable. In the final version, the declarations will be almost identical, the only difference will be to use channels, like:
```
mods = with (import <factorio-mods>); [
```
Then, users can run `nixos-channel --add https://probably-my-host-providing-daily-scraped-updates.com/factorio-mods factorio-mods; nixos-channel --update` to update all the mods they use in a coherent way.
