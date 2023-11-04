From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install xonsh modules
Date: Sat, 04 Nov 2023 06:11:13 +0000
Message-ID: <75786.c1793356349@nixpkgs.nixlore.dev>
In-Reply-To: <75786@nixpkgs.nixlore.dev>
References: <75786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75786#issuecomment-1793356349
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to do this without mach-nix, but I couldn't figure it out?

```
{ pkgs, config, ... }:
let
  python = pkgs.python311;
  pythonPkgs = with python.pkgs; [
    (python.pkgs.toPythonModule pkgs.xonsh)
    (python.pkgs.buildPythonPackage rec {
      pname = "xontrib-prompt-starship";
      version = "0.3.4";
      src = pkgs.fetchPypi {
        inherit pname version;
        sha256 = "2106d4e13618891f12657bd44f32ffba48cdeca18239031369de1a6fa4ff152b";
      };
      doCheck = false;
    })
  ];
in {
  home = {
    packages = [ (python.withPackages (ps: pythonPkgs)) ];
  };
}
```

But no dice,

```
@ home-manager switch
...
@ xontrib load starship_prompt
The following xontribs are enabled but not installed: 
   ['starship_prompt']
Please make sure that they are installed correctly by checking https://xonsh.github.io/awesome-xontribs/
```
