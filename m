From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Linode
Date: Wed, 07 Dec 2016 11:29:14 +0000
Message-ID: <13177.c265424120@nixpkgs.nixlore.dev>
In-Reply-To: <13177@nixpkgs.nixlore.dev>
References: <13177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13177#issuecomment-265424120
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you already have to edit configuration.nix to add the force option before installing,
you could also enter this snippet instead:

```
# /etc/nixos/configuration.nix
    packageOverrides = pkgs: rec {                                                                                                                                                             
      grub2 = pkgs.grub2.overrideDerivation (oldAttrs: {                                                                                                                                       
        buildInputs = oldAttrs.buildInputs ++ [pkgs.makeWrapper];                                                                                                                              
        preFixup = ''                                                                                                                                                                          
          wrapProgram "$out/sbin/grub-install" --add-flags "--force"                                                                                                                           
        '';                                                                                                                                                                                    
      }); 
    };
```
