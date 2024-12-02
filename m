From: "kennystrawnmusic" <kennystrawnmusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Mon, 02 Dec 2024 14:04:45 +0000
Message-ID: <81418.c2511634524@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-2511634524
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, for some reason we missing `xsser` from 24.11 and unstable channels (in 24.05 exists)
>
> As said in https://github.com/NixOS/nixpkgs/commit/8b0e9cecce44bf0395af2d31caf4464f96644a51
>
> > xsser has been removed because it was unmaintained and relies on a archived project
>
>
>
> But it still tool which people use, right? Am I missing something?

It's still available as `python311Packages.xsser` in unstable from my understanding. Just not in the latest Python version.

There are alternatives like XSStrike (used by Hack the Box Academy in the CPTS XSS module) and PwnXSS (used by EC-Council in CEHv12 Module 14) that aren't in the repositories at all and need to be. I happen to have the following custom package for PwnXSS already working on my end (as an embedded call to mkDerivation in my configuration.nix, alongside CUPP which is also absolutely necessary despite not being in the nixpkgs repository), so supporting PwnXSS should be as easy as copying and pasting this into the tree:
```nix
{
  pkgs ? import <nixpkgs> {},
  stdenv ? pkgs.stdenv,
  ...
}:
stdenv.mkDerivation rec {
  pname = "pwnxss";
  version = "0.5.0";

  format = "pyproject";

  src = builtins.fetchGit {
    url = "https://github.com/Pwn0Sec/PwnXSS";
    ref = "master";
  };

  propagatedBuildInputs = with pkgs; [
    (python3.withPackages(pypkgs: [
      pypkgs.wrapPython
      pypkgs.beautifulsoup4
      pypkgs.requests
    ]))
  ];

  buildInputs = propagatedBuildInputs;
  nativeBuildInputs = propagatedBuildInputs;

  pythonPath = with pkgs.python3Packages; [ beautifulsoup4 requests ];

  pwnxssExecutable = placeholder "out" + "/bin/pwnxss";

  installPhase = ''
    # Base directories
    install -dm755 $out/share/pwnxss
    install -dm755 $out/bin
    # Copy files
    cp -a --no-preserve=ownership * "$out/share/pwnxss"
    # Use wrapper script to allow execution from anywhere
    cat > $out/bin/pwnxss << EOF
    #!${pkgs.bash}/bin/bash
    cd $out/share/pwnxss
    python pwnxss.py \$@
    EOF
    chmod a+x $out/bin/pwnxss
  '';
}
```
On the bright side: at least MITRE uses nix-shell for eCTF…
