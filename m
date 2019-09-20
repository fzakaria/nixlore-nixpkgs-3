From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [WIP] djvulibre: adopt
Date: Fri, 20 Sep 2019 15:55:36 +0000
Message-ID: <69046.c533612053@nixpkgs.nixlore.dev>
In-Reply-To: <69046@nixpkgs.nixlore.dev>
References: <69046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69046#issuecomment-533612053
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What the heck.
First time bot tagget it being no rebuild.
Probably it is due to changes in upstream URL.
I don't think that `homepage` change triggers recompilation.

---

I see:
```fish
pkgs/top-level/all-packages.nix
pkgs/applications/kde/okular.nix
pkgs/tools/typesetting/pdf2djvu/default.nix
pkgs/tools/typesetting/djvu2pdf/default.nix
pkgs/tools/graphics/pdfread/default.nix
pkgs/applications/search/recoll/default.nix
pkgs/applications/graphics/djview/default.nix
pkgs/applications/graphics/gscan2pdf/default.nix
pkgs/applications/misc/djvulibre/default.nix
pkgs/applications/misc/gImageReader/default.nix
pkgs/applications/graphics/ImageMagick/7.0.nix
pkgs/applications/graphics/ImageMagick/default.nix
pkgs/applications/misc/qpdfview/default.nix
pkgs/applications/misc/k2pdfopt/default.nix
pkgs/applications/misc/zathura/djvu/default.nix
pkgs/desktops/gnome-3/core/evince/default.nix
```

I see, `ImageMagick` is _the_ dependency that triggers major cascade.
