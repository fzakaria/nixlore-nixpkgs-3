From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: subdirs.el isn't being loaded properly from load-path
Date: Thu, 01 Sep 2016 07:24:19 +0000
Message-ID: <18146.c243997502@nixpkgs.nixlore.dev>
In-Reply-To: <18146@nixpkgs.nixlore.dev>
References: <18146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18146#issuecomment-243997502
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou, I just tried briefly using the configuration described in the manual and I can confirm that subdirectories are still not added properly. `mu4e` goes into a sub-directory in the -deps derivation, but it is still not in the load path.
``` nix
{ pkgs ? import <nixpkgs> {} }: 

let
  myEmacs = pkgs.lib.overrideDerivation (pkgs.emacs25pre.override {
    withGTK3 = true;
    withGTK2 = false;
  }) (attrs: {
    postInstall = attrs.postInstall + ''
      rm $out/share/applications/emacs.desktop
    '';
  });
  emacsWithPackages = (pkgs.emacsPackagesNgGen myEmacs).emacsWithPackages;

in 
  emacsWithPackages (epkgs: (with epkgs.melpaStablePackages; [
  ]) ++ (with epkgs.melpaPackages; [
  ]) ++ (with epkgs.elpaPackages; [
  ]) ++ (with pkgs; [
    mu
    notmuch
  ]))
```
