From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: providing ImageMagick support
Date: Thu, 02 Jan 2020 15:57:55 +0000
Message-ID: <70631.c570250695@nixpkgs.nixlore.dev>
In-Reply-To: <70631@nixpkgs.nixlore.dev>
References: <70631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70631#issuecomment-570250695
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cab404 this works for me. I was using home manager and set `program.emacs.package = pkgs.emacs.override { imagemagick = pkgs.imagemagickBig; }`.

To easily check if this worked the following elisp should return `t`

```elisp
(image-type-available-p 'imagemagick)
```
