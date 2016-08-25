From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: use your own packages
Date: Thu, 25 Aug 2016 22:06:38 +0000
Message-ID: <17748.c242558135@nixpkgs.nixlore.dev>
In-Reply-To: <17748@nixpkgs.nixlore.dev>
References: <17748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17748#issuecomment-242558135
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh the following worked for me:

```
# /etc/nixos/configuration.nix
let
 tudscr.pkgs = [(pkgs.callPackage (import ./tudscr.nix) {})];  
 mytexlive = (pkgs.texlive.combine {                                                                                                                                                          
     inherit (pkgs.texlive) scheme-basic;                                                                                                                                                                    
     inherit tudscr;                                                                                                                                                                           
  });
in rec {
  environment.systemPackages = with pkgs; [mytexlive];
}                                                                                                                                                                                       
```

```
# tudscr.nix
{stdenv, fetchurl, unzip}:

stdenv.mkDerivation rec {
  version = "2.03a";
  pname = "tudscr";
  name = "${pname}-${version}";
  tlType = "run";

  src = fetchurl {
    url = "https://github.com/tud-cd/tudscr/releases/download/v${version}/tudscr_v${version}.zip";
    sha256 = "0cpz5chnqznh2bs5ni4m0fd0c38n99yh6wvdg8nxd80jk5hyh1zz";
  };

  buildInputs = [ unzip ];

  # Multiple files problem
  unpackPhase = ''
    mkdir tudscr
    cd tudscr
    unzip $src
  '';

  dontBuild = true;

  installPhase = "
    mkdir -p $out
    cp -prd doc tex $out
  ";

  meta = {
    branch = "3";
    platforms = stdenv.lib.platforms.unix;
  };
}
```

the `src` attribute can be also just a directory.
