From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: "Halo: The Master Chief Collection" fails to run on Proton
Date: Tue, 12 May 2020 18:26:07 +0000
Message-ID: <76516.c627514191@nixpkgs.nixlore.dev>
In-Reply-To: <76516@nixpkgs.nixlore.dev>
References: <76516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76516#issuecomment-627514191
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To not require a seperate installation you can use nix shell with this.
```
{ pkgs ? import <nixpkgs> {
    config = {
      allowBroken = true;
      allowUnfree = true;
      permittedInsecurePackages = [
        "p7zip-16.02"
      ];
    };
  }
}:

pkgs.mkShell {
  buildInputs = [
    (pkgs.steam.override {
      extraPkgs = pkgs: [ pkgs.cabextract pkgs.gnutls pkgs.openldap pkgs.winetricks ];
      nativeOnly = true;
    })
  ];
}
```
