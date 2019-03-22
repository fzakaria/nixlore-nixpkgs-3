From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 22 Mar 2019 03:53:21 +0000
Message-ID: <57027.c475485408@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-475485408
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right this is reproducible:
```nix
let
  nixpkgs = import <nixpkgs> {};
in
with nixpkgs.pkgs;

runCommand "rsvg-convert-test" {
    nativeBuildInputs = [ librsvg ];
  } ''
    mkdir -p $out
    cp ${uim.src}/pixmaps/{uim-gray.png,im_subst.svg} .
    # export XDG_DATA_DIRS="${shared-mime-info}/share"
    rsvg-convert -w 48 -h 48 -f png im_subst.svg -o $out/uim-dict.png
  ''
```
