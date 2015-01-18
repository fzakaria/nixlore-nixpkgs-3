From: "shakthimaan" <shakthimaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LaTeX Error: File `lmodern.sty' not found.
Date: Sun, 18 Jan 2015 07:07:30 +0000
Message-ID: <5822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5822
X-GitHub-Login: shakthimaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to use pandoc with PDF output on NixOS 14.12, but, I am getting the following error:
```
$ pandoc foo.md -o foo.pdf
! LaTeX Error: File `lmodern.sty' not found.

Type X to quit or <RETURN> to proceed,
or enter new name. (Default extension: sty)

Enter file name: 
! Emergency stop.
<read *> 

l.3 \usepackage
```
I have the following in /etc/nixos/configuration.nix:
```
environment.systemPackages = with pkgs; [
    wget emacs24 git python gnuplot notmuch
    haskellPackages.pandoc texLive tetex lmodern
];
```
Also
```
$ nix-env -qa \* | grep modern
lmodern-2.004.4
moderncv-1.5.1
moderntimeline-0.7
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5822
