From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RDY] fcitx: fix keyboard not found
Date: Wed, 27 Dec 2017 16:14:15 +0000
Message-ID: <29558.c354136387@nixpkgs.nixlore.dev>
In-Reply-To: <29558@nixpkgs.nixlore.dev>
References: <29558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29558#issuecomment-354136387
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It finally compiles with a subset of the packages, I haven't tried the others. It s much more time consuming than I had anticipated :/
```
         inputMethod = {
           enabled = "fcitx";
           fcitx.engines = with pkgs.fcitx-engines; [
             mozc
             hangul
             m17n
             libpinyin
         ];
```
I might try to enable other packages before cleaning .
