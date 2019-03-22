From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 22 Mar 2019 02:05:20 +0000
Message-ID: <57027.c475468313@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-475468313
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it is an issue with one special picture:
```nix
let
  nixpkgs = import <nixpkgs> {};
in
with nixpkgs.pkgs;

let
  source = fetchurl {
    url = https://github.com/uim/uim/raw/e82be288c87b8d0e8ea5ed671c76dad4b053f14f/pixmaps/im_subst.svg;
    sha256 = "062v99ghdc5a1g1h324y2ymknpfhz8nq7xxmx5y221hksl02wzqs";
  };
in runCommand "rsvg-convert-test" {
    nativeBuildInputs = [ librsvg ];
  } ''
    mkdir -p $out
    rsvg-convert -w 48 -h 48 -f png ${source} -o $out/uim-dict.png
  ''
```
But here adding shared-mime-info does not work:
```nix
let
  nixpkgs = import <nixpkgs> {};
in
with nixpkgs.pkgs;

let
  source = fetchurl {
    url = https://github.com/uim/uim/raw/e82be288c87b8d0e8ea5ed671c76dad4b053f14f/pixmaps/im_subst.svg;
    sha256 = "062v99ghdc5a1g1h324y2ymknpfhz8nq7xxmx5y221hksl02wzqs";
  };
in runCommand "rsvg-convert-test" {
    nativeBuildInputs = [ librsvg ];
  } ''
    mkdir -p $out
    export XDG_DATA_DIRS="${shared-mime-info}/share"
    rsvg-convert -w 48 -h 48 -f png ${source} -o $out/uim-dict.png
  ''
```
