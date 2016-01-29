From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 14:23:37 +0000
Message-ID: <12668.c176780049@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176780049
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To show some idea of how long this cache can be generated with CJK fonts: on my T440p laptop (Haswell Core i7, 512G SSD and 12G ram) this takes 32 seconds with this expression:

```
{ pkgs ? import ./. { } }:
let
  fontDirectories = with pkgs; [
    corefonts # Microsoft free fonts
    cm_unicode
    stix-otf
    dejavu_fonts
    source-code-pro
    noto-fonts
    noto-fonts-cjk
    noto-fonts-emoji
  ];
in pkgs.makeFontsCache { inherit fontDirectories; }
```

which, arguably, is a fairly standard set of fonts, apart from CJK ones. This cost would have to be taken by each user and window manager separately on start, repeatedly if there is no `$HOME` to store the results, without system-wide cache, but results in a 800K directory.
