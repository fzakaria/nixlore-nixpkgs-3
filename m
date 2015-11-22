From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Naming of packages
Date: Sun, 22 Nov 2015 13:50:49 +0000
Message-ID: <11052.c158760934@nixpkgs.nixlore.dev>
In-Reply-To: <11052@nixpkgs.nixlore.dev>
References: <11052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11052#issuecomment-158760934
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Tomasz,

This is a known issue. Although there are not 3 names for a package but 2.
Which is still problematic. This was mentioned in Eelco's talk[1], and package
names will go away with future releases of nix we will refer to via attr path.

[1] https://www.youtube.com/watch?v=QvH5qU1qBXY&list=PL_IxoDz1Nq2Y7mIxMZ28mVtjRbbnlVdmy

Quoting Tomasz Czyż (2015-11-21 23:57:50)

> or maybe allow nix to use that "crazy" names and keep original names for all
> packages?
> 
> Small comment from person who is testing nixos for 2 months as user/admin. It's
> a little crazy that there are 3 names for packages which gives me a lot of
> headaches and I waste time because of this.
> 
> For most user/admin tasks you need one name, the package name. In certain
> situations you need source package name which can generate few different
> packages (in nix it's attribute name).
> 1. that's crazy that in nixos source package and package names are completely
>    different even it it's 1:1 mapping (for example vimPlugins.ipython ->
>    vimplugin-vim-ipython-2015-06-23)
> 2. names of packages are very inconsistent, example:
> 
> nixos.pythonDocs.pdf_letter.python31                            python31-docs-pdf-letter-3.1.5
> nixos.python34Packages.sip                                      sip-4.14.7
> 
> that's cool that python libraries are prefixed with python- and "programs" are
> not, but why attribute name is not following that pattern?
> Also, some packages are not even following prefix pattern, for example
> syncthing is a program and in nixos its name is:
> 
> nixpkgs.go14Packages.syncthing                                  go1.4-syncthing-v0.11.25
> nixpkgs.go14Packages.syncthing-lib                              go1.4-syncthing-v0.11.25
> nixpkgs.syncthing                                               go1.4-syncthing-v0.11.25
> 
> ?? It's confusing.
> 3. There is third name in nixos, in nixpkgs in top-packages.nix:
> 
>   googleAuthenticator = callPackage ../os-specific/linux/google-authenticator { };
> 
> For some packages the same name is used and that very nice, but what's a huge
> duplication, so much writing:
> 
>   dnstop = callPackage ../tools/networking/dnstop { };
>   dhcp = callPackage ../tools/networking/dhcp { };
>   dhcpdump = callPackage ../tools/networking/dhcpdump { };
>   dhcpcd = callPackage ../tools/networking/dhcpcd { };
>   di = callPackage ../tools/system/di { };
>   diffoscope = callPackage ../tools/misc/diffoscope { };
>   diffstat = callPackage ../tools/text/diffstat { };
>   diffutils = callPackage ../tools/text/diffutils { };
> 
> What do you think guys about just keeping nix files with packages in
> directories and import them all during build time? This will simplify a lot
> from management point of view, adding packages, updating them will be much
> easier which can as well be on of the factors to attract users. That's what
> happened to Arch, it's extremely easy to build a package, write a file, put it
> and go!
> 
> I know that sometimes there is a need to pass environment or arguments to
> callPackage function, but maybe that can be done "automatically" or by some
> injection mechanism?
> 
> As well, the default.nix for packages is a little redundant, if I understand
> correctly nixos don't want to keep all versions like for example gentoo is
> doing, it wants to roll :-) There are of course special packages like python,
> gcc and few others and then you are using more nix files per package, but
> woulnd't be simples just instead of:
> 
> package1/default.nix
> package2/default.nix
> package3/1.0.nix
> package3/2.0.nix
> 
> just have
> 
> package1.nix
> package2.nix
> package3-1.0.nix
> package3-2.0.nix
> 
> ?

## 

Rok Garbas - http://www.garbas.si
