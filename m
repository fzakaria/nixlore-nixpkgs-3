From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad broken in mysterious ways on 20.03
Date: Thu, 23 Apr 2020 06:43:23 +0000
Message-ID: <85707.c618211148@nixpkgs.nixlore.dev>
In-Reply-To: <85707@nixpkgs.nixlore.dev>
References: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707#issuecomment-618211148
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch fails to apply on 1.14.1 (+ old.patches).

```nix
pkgs.libinput.overrideAttrs (old: {
  patches = old.patches ++ [
    (pkgs.fetchpatch {
      name = "dont-override-udev.patch";
      url = "https://gitlab.freedesktop.org/libinput/libinput/-/merge_requests/384.patch";
      sha256 = "184z9awskbs19qmlngqzvp5hp43g6lkxrzzqqpppb16j1y4gs45r";
    })
  ];
})
```
