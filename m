From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: add examples of overriding attrsets and functions
Date: Mon, 12 Jan 2015 09:58:07 +0000
Message-ID: <5725.c69548149@nixpkgs.nixlore.dev>
In-Reply-To: <5725@nixpkgs.nixlore.dev>
References: <5725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5725#issuecomment-69548149
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `packageOverrides` is rather tricky when used on attribute sets (such as `xorg`). The above erases whole `xorg` attrmap and puts only that one driver into it. I think this should do what you meant (only slightly changed):

```
  packageOverrides = pkgs: {
    xorg = pkgs.xorg // {
    xf86videoati = pkgs.lib.overrideDerivation pkgs.xorg.xf86videoati (attrs: attrs // {
      name = "xf86-video-ati-7.5.99";
      src = pkgs.fetchgit {
        url = "git://anongit.freedesktop.org/xorg/driver/xf86-video-ati";
        rev = "04da199231bb3f11cf17f94574a8df05855a7b82";
        sha256 = "45a76a7019ef503617c58218ced8308ef4fa4355218596ef4d8ea7ecfcb14c5e";
      };
      preConfigure = ''
        ./autogen.sh
      '';
      buildInputs = attrs.buildInputs ++ [ pkgs.autoreconfHook pkgs.xorg.utilmacros ];
    });
  };
  };
```
