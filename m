From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Wed, 21 Feb 2018 19:57:27 +0000
Message-ID: <11503.c367451271@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-367451271
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for future reference, in case others come across the ticket, here's what I've been doing lately that works well, allowing me to override everything I want to override, while preferring unstable packages to stable ones:

```
myPkgs = pkgs: epkgs: with epkgs;
  [ ... a list of all the Emacs packages I use ... ];

myEmacsPackageOverrides = emacs: super: self: with self;
  let withPatches = pkg: patches:
    overrideDerivation pkg (attrs: { inherit patches; }); in

  super.melpaPackages // {

  inherit (pkgs) fetchurl fetchgit fetchFromGitHub;
  inherit (pkgs) stdenv;
  inherit (stdenv) mkDerivation lib;
  inherit (lib) overrideDerivation;

  ... many packages overridden here, including Org ...
};

emacs26PackagesNg = pkgs.emacsPackagesNgGen emacs26;

customEmacs26Packages =
  emacs26PackagesNg.overrideScope (myEmacsPackageOverrides emacs26);

emacs26Env = pkgs.myEnvFun {
  name = "emacs26";
  buildInputs = [ (customEmacs26Packages.emacsWithPackages myPkgs) ];
};
```
