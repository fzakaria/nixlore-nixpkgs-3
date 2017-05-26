From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate more symlinks for '.so'-files
Date: Fri, 26 May 2017 08:50:45 +0000
Message-ID: <26086.c304228287@nixpkgs.nixlore.dev>
In-Reply-To: <26086@nixpkgs.nixlore.dev>
References: <26086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26086#issuecomment-304228287
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I know that most of the prefixes wouldn't be used , but it would be more flexible for adding new/custom software. Nixos is great at letting Ubuntu/... packages run in a custom environment without modification and this would probably take that compatibility even further.

Could we make it an option just for custom environments, if not for all packages?

Found my broken dependency already 'fixed' in nixos, but resolved for the one package only. 
```
# cd $NIXPKGS; grep -r "ln -s.*\.so\." .
...
./pkgs/applications/audio/bitwig-studio/default.nix:      ln -s ${bzip2.out}/lib/libbz2.so.1.0.6 libbz2.so.1.0
...
```
Such cases probably should be fixed on a library level, as it leads to code duplication, if it's always fixed individually.
