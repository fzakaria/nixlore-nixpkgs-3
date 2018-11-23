From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imwheel: init at 1.0.0pre12
Date: Fri, 23 Nov 2018 23:00:15 +0000
Message-ID: <50868.rc236024991@nixpkgs.nixlore.dev>
In-Reply-To: <50868.rc236024771@nixpkgs.nixlore.dev>
References: <50868@nixpkgs.nixlore.dev> <50868.rc236024771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50868#discussion_r236024991
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/imwheel/default.nix b/pkgs/tools/X11/imwheel/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    url = "mirror://sourceforge/imwheel/${name}.tar.gz";
> +    sha256 = "2320ed019c95ca4d922968e1e1cbf0c075a914e865e3965d2bd694ca3d57cfe3";
> +  };
> +
> +  buildInputs = [ libX11 libXext libXi libXmu libXt libXtst ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile.in --replace "ETCDIR = " "ETCDIR = $out"

I thought it was only a sample, but based on the docs it's probably sourced first:
```
       $HOME/.imwheelrc                                                                                                                    
            The users configuration file.                                                                                                  
                                                                                                                                           
       /etc/X11/imwheel/imwheelrc                                                                                                          
            The global location for the configuration                                                                                      
            file, it is always loaded.  Overided by                                                                                        
            the users configuration file.
```
