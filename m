From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: System configuration
Date: Tue, 07 Jun 2016 14:22:55 +0000
Message-ID: <16000.c224296150@nixpkgs.nixlore.dev>
In-Reply-To: <16000@nixpkgs.nixlore.dev>
References: <16000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16000#issuecomment-224296150
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB 

>  I don't subscribe to the theory that one should draw an arbitrary line somewhere and say that managing "desktop wallpapers" is not part of configuration management; it is.

I think, Nixos is incomplete in this sense. There is an authority, that defines what parts of a system should be available to all NixOS users.

Their is bunch of override mechanisms in Nixos to overcome this issue, but often you have to copypaste some solution (I'm talking about nixos modules now) and heavily patch code.

> It appears the language simply isn't there to express these things

Hardly true. You _can_ build your own nixos by patching nixpkgs sources when overrides are too limited. 

> I wanted to do a checkout of some Mercurial repository as part of a nix-rebuild switch

```
  system.activationScripts.fetch-some-hg-on-nixos-rebuild = {
    text = ''
          mkdir -p "$hgfolder"
          if [ ! -d "$hgfolder/.hg" ]; then
            echo "Creating repository $hgfolder for $hgurl..."
            cd $hgfolder && ${pkgs.mercurial}/bin/hg init ${exts}
            echo -e "[paths]\ndefault = $hgurl" > $hgfolder/.hg/hgrc
            echo "Finished creating repository!"
          fi        
          ${pkgs.mercurial}/bin/hg pull -u ${exts} -R $hgfolder
    '';
    deps = [];
  };
```

(no timeout, but easy to add)
